@echo off
rem Removes the mod pack from your game.
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1" %*
set "MODPACK_RC=%ERRORLEVEL%"
pause
exit /b %MODPACK_RC%
