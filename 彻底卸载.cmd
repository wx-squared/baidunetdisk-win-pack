@echo off
cd /d "%~dp0"
if not exist "%~dp0state" mkdir "%~dp0state"
set "LOCALAPPDATA=%~dp0state"
"fuck_baidunetdisk-windows-x64.exe" -uninstall
echo.
echo Done. Press any key.
pause >nul