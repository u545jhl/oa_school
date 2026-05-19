@echo off
cd /d "%~dp0"
echo Stopping Campus OA System...
echo.

echo Killing processes on port 8888 (backend)...
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8888" ^| find "LISTENING"') do (
    taskkill /F /PID %%a
)

echo Killing processes on port 3000 (frontend)...
for /f "tokens=5" %%a in ('netstat -aon ^| find ":3000" ^| find "LISTENING"') do (
    taskkill /F /PID %%a
)

echo.
echo Done! All processes stopped.
pause
