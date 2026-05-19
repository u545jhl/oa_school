@echo off
cd /d "%~dp0"
echo Starting Campus OA System...
echo.

echo Step 1: Check and install frontend dependencies...
if not exist "oa-frontend\node_modules\" (
    echo Installing npm packages...
    cd oa-frontend
    call npm install
    cd ..
)

echo.
echo Step 2: Start backend...
start "OA Backend" cmd /k "cd /d %~dp0oa-backend && mvn spring-boot:run"

echo.
echo Step 3: Start frontend...
timeout /t 10 /nobreak >nul
start "OA Frontend" cmd /k "cd /d %~dp0oa-frontend && npm run dev"

echo.
echo Opening browser...
timeout /t 5 /nobreak >nul
start http://localhost:3000

echo.
echo Done!
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:8888
echo Login:    admin / 123456
echo.
pause
