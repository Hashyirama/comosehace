@echo off
cd /d "%~dp0"
echo Mostrando logs ao vivo (feche a janela para sair)...
docker compose logs -f --tail 50
