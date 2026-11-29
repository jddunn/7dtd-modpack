@echo off
rem Installs the 7 Days to Die mod pack into your game (see README.md).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
pause
