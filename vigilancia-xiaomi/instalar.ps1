# Instalador do servidor de vigilancia 24h (Windows 10/11).
# Uso: de duplo clique em "instalar.bat" (pode rodar de novo quantas vezes quiser).
#
# O que faz:
#   1. Instala o Docker Desktop (se faltar) e configura para iniciar com o Windows
#   2. Pergunta onde salvar, por quantos dias guardar e a senha do painel
#   3. Impede o PC de suspender/hibernar (na tomada)
#   4. Liga o servidor (go2rtc + gravador) e abre o painel no navegador

$ErrorActionPreference = 'Continue'
Set-Location -LiteralPath $PSScriptRoot

function Passo($texto) { Write-Host "`n==> $texto" -ForegroundColor Cyan }
function Ok($texto)    { Write-Host "    OK: $texto" -ForegroundColor Green }
function Aviso($texto) { Write-Host "    ATENCAO: $texto" -ForegroundColor Yellow }
function Sair($codigo) { Read-Host "`nPressione Enter para fechar"; exit $codigo }
function DockerRodando { cmd /c "docker info >nul 2>&1"; return ($LASTEXITCODE -eq 0) }

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  Servidor de vigilancia 24h - camera Xiaomi " -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# ---------------------------------------------------------------- 1. Docker
Passo "Verificando o Docker"
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Host "    Docker nao encontrado. Instalando o Docker Desktop (pode pedir permissao de administrador)..."
        winget install -e --id Docker.DockerDesktop --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -ne 0) {
            Aviso "A instalacao automatica falhou. Instale manualmente pelo site que vai abrir."
            Start-Process "https://www.docker.com/products/docker-desktop/"
            Sair 1
        }
    } else {
        Aviso "winget nao disponivel. Instale o Docker Desktop pelo site que vai abrir."
        Start-Process "https://www.docker.com/products/docker-desktop/"
        Sair 1
    }
    Write-Host ""
    Aviso "Docker Desktop instalado. Agora:"
    Write-Host "      1) REINICIE o computador"
    Write-Host "      2) Abra o 'Docker Desktop' uma vez e aceite os termos (se pedir para atualizar o WSL, aceite)"
    Write-Host "      3) De duplo clique em instalar.bat de novo"
    Sair 0
}
Ok "Docker instalado"

if (-not (DockerRodando)) {
    Write-Host "    Iniciando o Docker Desktop (pode levar 1-3 minutos)..."
    $exe = Join-Path $env:ProgramFiles "Docker\Docker\Docker Desktop.exe"
    if (Test-Path $exe) { Start-Process $exe }
    $limite = (Get-Date).AddMinutes(4)
    while (-not (DockerRodando) -and (Get-Date) -lt $limite) { Start-Sleep -Seconds 5; Write-Host "." -NoNewline }
    Write-Host ""
    if (-not (DockerRodando)) {
        Aviso "O Docker nao iniciou. Abra o 'Docker Desktop', resolva o que ele pedir (ex.: atualizar WSL) e rode instalar.bat de novo."
        Sair 1
    }
}
Ok "Docker em execucao"

# Iniciar o Docker Desktop junto com o Windows
foreach ($nome in @("settings-store.json", "settings.json")) {
    $arq = Join-Path $env:APPDATA "Docker\$nome"
    if (Test-Path $arq) {
        try {
            $cfg = Get-Content -Raw -LiteralPath $arq | ConvertFrom-Json
            $cfg | Add-Member -NotePropertyName "AutoStart" -NotePropertyValue $true -Force
            $cfg | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $arq -Encoding UTF8
            Ok "Docker Desktop vai iniciar junto com o Windows"
        } catch { Aviso "Nao consegui ativar o inicio automatico. Ative em Docker Desktop > Settings > General > 'Start Docker Desktop when you sign in'." }
        break
    }
}

# ---------------------------------------------------------------- 2. Configuracao
Passo "Configuracao"
if (Test-Path ".env") {
    Ok "Configuracao ja existe (.env) - mantendo. Apague o arquivo .env para configurar de novo."
} else {
    $padraoPasta = if (Test-Path "D:\") { "D:\Gravacoes" } else { "C:\Gravacoes" }
    $pasta = Read-Host "    Pasta para salvar as gravacoes [Enter = $padraoPasta]"
    if ([string]::IsNullOrWhiteSpace($pasta)) { $pasta = $padraoPasta }

    $dias = Read-Host "    Guardar gravacoes por quantos dias? [Enter = 14]"
    if ($dias -notmatch '^\d+$') { $dias = "14" }

    $cams = Read-Host "    Quantas cameras? [Enter = 1]"
    if ($cams -notmatch '^[1-9]\d*$') { $cams = 1 }
    $listaCams = (1..[int]$cams | ForEach-Object { "camera$_" }) -join ","

    New-Item -ItemType Directory -Force -Path $pasta | Out-Null
    $pastaDocker = $pasta -replace '\\', '/'

    @(
        "TZ=America/Sao_Paulo"
        "CAMERAS=$listaCams"
        "PASTA_GRAVACOES=$pastaDocker"
        "SEGMENTO_MINUTOS=10"
        "RETENCAO_DIAS=$dias"
        "ESPACO_MINIMO_GB=20"
    ) | Set-Content -LiteralPath ".env" -Encoding ASCII
    Ok "Gravacoes em $pasta, guardadas por $dias dias, cameras: $listaCams"
}

if (Test-Path "go2rtc\go2rtc.yaml") {
    Ok "go2rtc.yaml ja existe - mantendo (login Xiaomi e senha preservados)"
} else {
    $senha = Read-Host "    Crie uma senha para o painel (usuario: admin) [Enter = gerar automatica]"
    if ([string]::IsNullOrWhiteSpace($senha)) {
        $senha = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 12 | ForEach-Object { [char]$_ })
    }
    $yaml = Get-Content -Raw -LiteralPath "go2rtc\go2rtc.exemplo.yaml"
    $yaml = $yaml -replace 'password: troque-esta-senha', "password: `"$senha`""
    [IO.File]::WriteAllText((Join-Path $PSScriptRoot "go2rtc\go2rtc.yaml"), $yaml)
    "Painel: http://localhost:1984  usuario: admin  senha: $senha" |
        Set-Content -LiteralPath "SENHA-DO-PAINEL.txt" -Encoding ASCII
    Ok "Senha salva em SENHA-DO-PAINEL.txt"
}

# ---------------------------------------------------------------- 3. Energia
Passo "Configurando energia (PC nunca suspende quando ligado na tomada)"
powercfg /change standby-timeout-ac 0   | Out-Null
powercfg /change hibernate-timeout-ac 0 | Out-Null
if ($LASTEXITCODE -eq 0) { Ok "Suspensao e hibernacao desativadas na tomada" }
else { Aviso "Nao consegui alterar. Configure em Configuracoes > Sistema > Energia > Suspender: Nunca." }

# ---------------------------------------------------------------- 4. Ligar
Passo "Ligando o servidor (a primeira vez baixa ~200 MB, aguarde)"
docker compose up -d --build
if ($LASTEXITCODE -ne 0) {
    Aviso "Falhou ao iniciar. Veja a mensagem acima. Se for erro de 'File sharing', libere a unidade em Docker Desktop > Settings > Resources > File sharing."
    Sair 1
}
Ok "Servidor rodando (reinicia sozinho com o PC)"

$ip = (Get-NetIPConfiguration -ErrorAction SilentlyContinue |
       Where-Object { $_.IPv4DefaultGateway -ne $null } |
       Select-Object -First 1).IPv4Address.IPAddress

Write-Host ""
Write-Host "=============================================" -ForegroundColor Green
Write-Host "  PRONTO! Falta so conectar a camera:" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host "  1) No painel que vai abrir, entre com admin + a senha (SENHA-DO-PAINEL.txt)"
Write-Host "  2) Add > Xiaomi > login com a conta do app Mi Home"
Write-Host "  3) Copie o link xiaomi://... da camera"
Write-Host "  4) Em Config, dentro de 'streams:', cole:   camera1: xiaomi://...link..."
Write-Host "     Salve e de duplo clique em reiniciar.bat"
Write-Host ""
Write-Host "  Painel neste PC:        http://localhost:1984"
if ($ip) {
Write-Host "  Painel de outro aparelho: http://${ip}:1984"
Write-Host "  VLC (ao vivo):          rtsp://${ip}:8554/camera1"
}
Start-Process "http://localhost:1984"
Sair 0
