#!/usr/bin/env python3
"""Claude Watch Monitor - envia notificacoes ntfy a partir de hooks do Claude Code.

Somente notificacao: nunca devolve decisao ao Claude, nunca bloqueia, nunca
falha de forma visivel (sempre sai com codigo 0 e sem saida no stdout).

Variaveis de ambiente:
  NTFY_URL    URL do servidor (padrao: https://ntfy.sh)
  NTFY_TOPIC  topico privado (obrigatorio)
  NTFY_TOKEN  token de acesso (recomendado; nunca grave em arquivo)
"""
import hashlib
import json
import os
import re
import sys
import tempfile
import time
import urllib.request

MAX_LEN = 180
RATE_LIMIT_PER_MIN = 10
DEDUPE_SECONDS = 30
HTTP_TIMEOUT = 5

REDACTIONS = [
    (re.compile(r"(?i)\b(authorization|bearer)\s*[:=]?\s*\S+"), r"\1 ***"),
    (re.compile(r"(?i)\b([\w-]*(?:token|secret|passw(?:or)?d|pwd|api[_-]?key)[\w-]*)(\s*[=:]\s*|\s+)\S+"), r"\1\2***"),
    (re.compile(r"(?i)(--?(?:token|password|passwd|secret|api-?key)[= ])\S+"), r"\1***"),
    (re.compile(r"\b(?:sk|pk|ghp|gho|ghs|xox[abp]|AKIA)[-_A-Za-z0-9]{12,}"), "***"),
    (re.compile(r"(?i)[^\s\"']*\.env(?:\.\w+)?\b"), "[.env]"),
    (re.compile(r"(?i)(://[^/\s:@]+:)[^@\s]+@"), r"\1***@"),
]

TITLES = {
    "PermissionRequest": "Claude pede autorizacao",
    "Notification": "Claude precisa da sua atencao",
    "Stop": "Claude terminou a tarefa",
}
PRIORITY = {"PermissionRequest": "high", "Notification": "high", "Stop": "default"}
TAGS = {"PermissionRequest": "lock", "Notification": "bell", "Stop": "white_check_mark"}


def redact(text: str) -> str:
    for pattern, repl in REDACTIONS:
        text = pattern.sub(repl, text)
    return text


def truncate(text: str, limit: int = MAX_LEN) -> str:
    text = " ".join(text.split())
    return text if len(text) <= limit else text[: limit - 1] + "…"


def summarize_action(tool: str, tool_input: dict) -> str:
    ti = tool_input or {}
    if tool == "Bash":
        detail = ti.get("command", "")
    elif tool in ("Edit", "Write", "MultiEdit", "NotebookEdit", "Read"):
        detail = ti.get("file_path") or ti.get("notebook_path") or ""
    elif tool == "WebFetch":
        url = ti.get("url", "")
        m = re.match(r"https?://([^/\s]+)", url)
        detail = m.group(1) if m else url
    elif tool == "WebSearch":
        detail = ti.get("query", "")
    else:
        detail = next((str(v) for v in ti.values() if isinstance(v, (str, int))), "")
    return truncate(redact(str(detail)), MAX_LEN - len(tool) - 2) if detail else ""


def build_message(data: dict):
    event = data.get("hook_event_name", "")
    project = re.split(r"[\\/]", (data.get("cwd") or "").rstrip("/\\"))[-1] or "projeto"
    if event == "PermissionRequest":
        tool = data.get("tool_name", "ferramenta")
        action = summarize_action(tool, data.get("tool_input") or {})
        body = f"{tool}: {action}" if action else tool
        return event, f"{body}\n[{project}] Responda no computador."
    if event == "Notification":
        msg = data.get("message") or "Claude precisa da sua atencao"
        return event, truncate(redact(msg))
    if event == "Stop":
        return event, f"Projeto: {project}"
    return None, None


def _state_path(name: str) -> str:
    return os.path.join(tempfile.gettempdir(), f"claude_watch_{name}.json")


def _load(path: str):
    try:
        with open(path, "r", encoding="utf-8") as f:
            return json.load(f)
    except Exception:
        return None


def _save(path: str, obj) -> None:
    try:
        with open(path, "w", encoding="utf-8") as f:
            json.dump(obj, f)
    except Exception:
        pass


def allowed_to_send(event: str, message: str) -> bool:
    now = time.time()
    # Deduplicacao
    digest = hashlib.sha256(f"{event}|{message}".encode()).hexdigest()
    dpath = _state_path("dedupe")
    seen = _load(dpath) or {}
    seen = {k: t for k, t in seen.items() if now - t < DEDUPE_SECONDS}
    if digest in seen:
        return False
    seen[digest] = now
    _save(dpath, seen)
    # Limite por minuto
    rpath = _state_path("rate")
    stamps = [t for t in (_load(rpath) or []) if now - t < 60]
    if len(stamps) >= RATE_LIMIT_PER_MIN:
        return False
    stamps.append(now)
    _save(rpath, stamps)
    return True


def send(event: str, message: str) -> None:
    topic = os.environ.get("NTFY_TOPIC")
    if not topic:
        return
    base = os.environ.get("NTFY_URL", "https://ntfy.sh").rstrip("/")
    if not base.startswith("https://") and not base.startswith("http://localhost") \
            and not base.startswith("http://127.0.0.1"):
        return  # exige HTTPS (exceto loopback para testes)
    headers = {
        "Title": TITLES[event],
        "Priority": PRIORITY[event],
        "Tags": TAGS[event],
        "Content-Type": "text/plain; charset=utf-8",
    }
    token = os.environ.get("NTFY_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(
        f"{base}/{topic}", data=message.encode("utf-8"), headers=headers, method="POST"
    )
    with urllib.request.urlopen(req, timeout=HTTP_TIMEOUT):
        pass


def main() -> int:
    try:
        data = json.load(sys.stdin)
        event, message = build_message(data)
        if event and allowed_to_send(event, message):
            send(event, message)
    except Exception:
        pass  # falha de notificacao nunca pode afetar o Claude
    return 0


if __name__ == "__main__":
    sys.exit(main())
