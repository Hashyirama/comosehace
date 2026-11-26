# Vigilância 24h com câmera Xiaomi — servidor grátis no seu PC

Transforma um computador que fica ligado 24h num **gravador de vigilância (NVR)** para câmeras Xiaomi / Mi Home.
**Sem assinatura, sem nuvem paga, sem precisar de cartão SD.**

```
Câmera Xiaomi ──(rede local)──> go2rtc ──RTSP──> gravador (ffmpeg) ──> pasta de gravações
                                   │                                    └─ limpeza automática
                                   └─> ver ao vivo no navegador / VLC
```

- **go2rtc** conecta na câmera usando o protocolo da Xiaomi (o vídeo vem direto pela sua rede).
- **gravador** grava 24h em arquivos `.mp4` de 10 minutos, uma pasta por dia, e apaga os antigos sozinho.

> ⚠️ **Compatibilidade:** o suporte a Xiaomi do go2rtc é recente e **nem todo modelo funciona**.
> Veja a lista de modelos testados: https://github.com/AlexxIT/go2rtc/issues/1982
> A maioria das câmeras de 2020 em diante (C200, C300, C400, CW300, CW400, etc.) usa o protocolo novo e costuma funcionar.
> O PC precisa de internet a cada conexão (só para pegar a chave de criptografia); o vídeo em si fica na rede local.

---

## ⚡ Instalação rápida no Windows (recomendado)

1. Baixe esta pasta para o PC (por exemplo em `C:\vigilancia-xiaomi`).
2. Dê **duplo clique em `instalar.bat`** e responda às perguntas (pasta, dias de gravação, senha).
   - Se o Docker não estiver instalado, ele instala e pede para **reiniciar o PC** — depois rode `instalar.bat` de novo.
3. O painel abre no navegador: siga o **passo 4** abaixo para conectar a câmera e depois dê duplo clique em `reiniciar.bat`.

Atalhos: `reiniciar.bat` (aplica mudanças) · `ver-logs.bat` (ver se está gravando) · `SENHA-DO-PAINEL.txt` (sua senha).

A instalação manual abaixo é para Linux ou para quem prefere fazer passo a passo.

## 1. Instalar o Docker

- **Windows 10/11:** instale o [Docker Desktop](https://www.docker.com/products/docker-desktop/) (aceite usar WSL 2).
  Em *Settings → General*, marque **"Start Docker Desktop when you sign in"** para ele iniciar sozinho.
- **Linux (Ubuntu/Debian):** `curl -fsSL https://get.docker.com | sh`

## 2. Preparar os arquivos

Baixe esta pasta (`vigilancia-xiaomi`) no PC e, dentro dela:

**Windows (PowerShell):**
```powershell
copy .env.exemplo .env
copy go2rtc\go2rtc.exemplo.yaml go2rtc\go2rtc.yaml
```

**Linux:**
```bash
cp .env.exemplo .env
cp go2rtc/go2rtc.exemplo.yaml go2rtc/go2rtc.yaml
```

Edite:
- `go2rtc/go2rtc.yaml` → troque a **senha** do painel (`password:`).
- `.env` → escolha onde salvar (`PASTA_GRAVACOES`, ex.: `D:/Gravacoes`) e por quantos dias guardar (`RETENCAO_DIAS`).

## 3. Ligar o servidor

```bash
docker compose up -d --build
```

Ele volta a funcionar sozinho depois de reiniciar o PC ou se a câmera cair.

## 4. Conectar a câmera Xiaomi

1. No navegador do PC, abra **http://localhost:1984** (de outro aparelho: `http://IP-DO-PC:1984`). Entre com o usuário e a senha do passo 2.
2. Clique em **Add → Xiaomi** e faça login com a **mesma conta do app Mi Home**.
   Pode pedir código por e-mail/SMS ou captcha.
3. Depois do login, carregue as câmeras da conta (se pedir, escolha a região da conta) e **copie o link** `xiaomi://...` da sua câmera.
4. Vá em **Config** (editor no painel) e, em `streams:`, cole:
   ```yaml
   streams:
     camera1: xiaomi://...link-copiado...
   ```
   Salve e reinicie: `docker compose restart`.
5. Teste em **Streams** → `camera1` → *stream*. Se aparecer a imagem, já está gravando.

> Dica: na câmera, reserve um **IP fixo** no roteador para ela não mudar de endereço.

**Qualidade:** se a imagem vier em baixa resolução, adicione `&subtype=hd` (ou `&subtype=3` em câmeras 2K/3K) no fim do link.

**Mais câmeras:** adicione `camera2: xiaomi://...` no `go2rtc.yaml` e no `.env` use `CAMERAS=camera1,camera2`. Depois `docker compose up -d`.

## 5. Onde ficam as gravações

```
gravacoes/
  camera1/
    2026-11-26/
      00-00-00.mp4
      00-10-00.mp4
      ...
```

Abra com o **VLC** (ou qualquer player). Os arquivos são gravados de forma "segura": se a energia cair, o vídeo até o momento continua abrindo.

## 6. Assistir ao vivo

- **Navegador:** `http://IP-DO-PC:1984`
- **VLC (PC ou celular):** *Abrir fluxo de rede* → `rtsp://IP-DO-PC:8554/camera1`

Para ver **fora de casa** sem abrir portas no roteador, instale o [Tailscale](https://tailscale.com/) (grátis) no PC e no celular e use o IP do Tailscale no lugar do IP do PC.

## Quanto espaço vou precisar?

A câmera manda o vídeo já comprimido (H.264/H.265), sem recompressão. Valores aproximados por câmera:

| Resolução | Por dia | 14 dias | 30 dias |
|---|---|---|---|
| 1080p | 10–20 GB | 140–280 GB | 300–600 GB |
| 2K / 3MP | 20–35 GB | 280–490 GB | 600 GB–1 TB |

Se o disco ficar com menos de `ESPACO_MINIMO_GB` livres, os dias mais antigos são apagados automaticamente — **o disco nunca enche**.

## Comandos úteis

| O que | Comando |
|---|---|
| Ver se está gravando | `docker compose logs -f gravador` |
| Ver logs da câmera | `docker compose logs -f go2rtc` |
| Reiniciar | `docker compose restart` |
| Parar | `docker compose down` |
| Atualizar | `docker compose pull && docker compose up -d --build` |

## Problemas comuns

- **`conexão perdida ... Tentando novamente` no log do gravador** → a câmera ainda não está configurada no go2rtc, ou o nome não é `camera1`. Confira o passo 4.
- **Câmera não aparece / não abre no go2rtc** → o modelo pode não ser compatível ainda (veja o link no topo). Atualize o firmware da câmera no app e tente de novo.
- **Funciona e depois para** → verifique se o PC não está entrando em suspensão (Windows: *Energia → Suspender: Nunca*).
- **Windows: a pasta `D:/Gravacoes` não funciona** → em Docker Desktop, *Settings → Resources → File sharing*, libere a unidade.

## Privacidade e segurança

- `go2rtc/go2rtc.yaml` guarda o **token da sua conta Xiaomi** e `.env` suas configurações — não compartilhe (já estão no `.gitignore`).
- Não abra as portas 1984/8554 no roteador para a internet; use Tailscale para acesso remoto.
- Se for gravar áreas comuns ou de vizinhos, respeite a lei local de privacidade (no Brasil, a LGPD).
