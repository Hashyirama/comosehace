#!/usr/bin/env bash
# Gravação contínua 24h de cada câmera + limpeza automática.
#
# Estrutura gerada:
#   /gravacoes/<camera>/<AAAA-MM-DD>/<HH-MM-SS>.mp4
set -u

CAMERAS="${CAMERAS:-camera1}"
SEGMENTO_MINUTOS="${SEGMENTO_MINUTOS:-10}"
RETENCAO_DIAS="${RETENCAO_DIAS:-14}"
ESPACO_MINIMO_GB="${ESPACO_MINIMO_GB:-20}"
RTSP_BASE="${RTSP_BASE:-rtsp://go2rtc:8554}"
DESTINO="${DESTINO:-/gravacoes}"

log() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"; }

segundos_ate_meia_noite() {
  local agora amanha
  agora=$(date +%s)
  amanha=$(date -d "$(date -d '+1 day' +%Y-%m-%d) 00:00:00" +%s)
  echo $(( amanha - agora ))
}

# Grava uma câmera para sempre. A cada meia-noite reinicia numa pasta nova (um dia por pasta).
gravar_camera() {
  local cam="$1"
  while true; do
    local dia pasta duracao
    dia=$(date +%Y-%m-%d)
    pasta="$DESTINO/$cam/$dia"
    mkdir -p "$pasta"
    duracao=$(segundos_ate_meia_noite)
    log "[$cam] gravando em $pasta (até a meia-noite: ${duracao}s)"

    ffmpeg -hide_banner -loglevel warning -nostdin \
      -rtsp_transport tcp -timeout 10000000 \
      -i "$RTSP_BASE/$cam" \
      -t "$duracao" \
      -map 0:v -map 0:a? \
      -c:v copy -c:a aac -b:a 32k \
      -f segment \
      -segment_time $(( SEGMENTO_MINUTOS * 60 )) \
      -segment_atclocktime 1 \
      -reset_timestamps 1 \
      -strftime 1 \
      -segment_format mp4 \
      -segment_format_options movflags=+frag_keyframe+empty_moov+default_base_moof \
      "$pasta/%H-%M-%S.mp4"

    status=$?
    # Saída normal (chegou à meia-noite) -> segue direto. Erro (câmera offline etc.) -> espera e tenta de novo.
    if [ "$(date +%Y-%m-%d)" = "$dia" ]; then
      log "[$cam] conexão perdida (código $status). Tentando novamente em 10s..."
      sleep 10
    fi
  done
}

espaco_livre_gb() {
  df -P -BG "$DESTINO" | awk 'NR==2 { gsub("G","",$4); print $4 }'
}

# Remove gravações antigas e garante espaço mínimo livre no disco.
limpeza() {
  while true; do
    find "$DESTINO" -type f -name '*.mp4' -mmin +$(( RETENCAO_DIAS * 1440 )) -delete 2>/dev/null
    find "$DESTINO" -mindepth 1 -type d -empty -delete 2>/dev/null

    local livre mais_antigo
    livre=$(espaco_livre_gb)
    while [ -n "$livre" ] && [ "$livre" -lt "$ESPACO_MINIMO_GB" ]; do
      # pasta de dia mais antiga entre todas as câmeras (sem contar o dia de hoje)
      mais_antigo=$(find "$DESTINO" -mindepth 2 -maxdepth 2 -type d ! -name "$(date +%Y-%m-%d)" \
                    -printf '%f %p\n' | sort | head -n1 | cut -d' ' -f2-)
      [ -z "$mais_antigo" ] && break
      log "Pouco espaço (${livre}GB livres). Apagando $mais_antigo"
      rm -rf "$mais_antigo"
      livre=$(espaco_livre_gb)
    done
    sleep 600
  done
}

log "Iniciando. Câmeras: $CAMERAS | blocos de ${SEGMENTO_MINUTOS} min | retenção ${RETENCAO_DIAS} dias | mínimo livre ${ESPACO_MINIMO_GB}GB"

limpeza &
IFS=',' read -ra LISTA <<< "$CAMERAS"
for cam in "${LISTA[@]}"; do
  cam="$(echo "$cam" | tr -d '[:space:]')"
  [ -n "$cam" ] && gravar_camera "$cam" &
done

wait
