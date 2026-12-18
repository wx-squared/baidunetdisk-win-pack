@echo off
cd /d "%~dp0"
icacls "%~dp0." /setintegritylevel "(OI)(CI)M" /T
echo.
echo Integrity label set to Medium for this folder. Try the launcher again.
pause