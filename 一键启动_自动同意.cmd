@echo off
cd /d "%~dp0"
if not exist "%~dp0state" mkdir "%~dp0state"
set "LOCALAPPDATA=%~dp0state"
echo Starting fuck_baidunetdisk (auto accept, 300s per ticket)...
echo State dir is kept under this folder: state\fuck_baidunetdisk
echo If Windows shows a certificate warning, click Yes.
echo Keep this window open while downloading. Close it or press Ctrl+C to stop.
echo.
echo y| "fuck_baidunetdisk-windows-x64.exe" -seconds 300
echo.
echo Tool exited. Configuration should be restored.
pause