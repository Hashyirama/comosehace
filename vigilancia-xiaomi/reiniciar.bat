@echo off
cd /d "%~dp0"
echo Reiniciando o servidor...
docker compose restart
echo.
echo Pronto. Veja se esta gravando:
docker compose logs --tail 20 gravador
pause
