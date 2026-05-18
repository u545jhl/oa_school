@echo off
setlocal
set /a COUNT=0
:loop
set /a COUNT+=1
if %COUNT% GTR 45 exit /b 1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0wait-backend.ps1" >nul 2>&1
if not errorlevel 1 exit /b 0
timeout /t 2 /nobreak >nul
goto loop
