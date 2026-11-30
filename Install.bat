@echo off
rem Installs the 7 Days to Die mod pack into your game (see README.md).
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
set "MODPACK_RC=%ERRORLEVEL%"
pause
exit /b %MODPACK_RC%
