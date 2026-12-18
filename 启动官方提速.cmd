@echo off
cd /d "%~dp0"
if not exist "%~dp0state" mkdir "%~dp0state"
set "LOCALAPPDATA=%~dp0state"
echo fuck_baidunetdisk v1.2.4 launcher (interactive)
echo State dir is kept under this folder: state\fuck_baidunetdisk
echo First run: type y and press Enter to accept the notice.
echo If Windows shows a certificate warning, click Yes.
echo Keep this window open while downloading. Closing it restores settings.
echo.
"fuck_baidunetdisk-windows-x64.exe" -seconds 300
echo.
echo Tool exited. Configuration should be restored.
pause