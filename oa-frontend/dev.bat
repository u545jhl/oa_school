@echo off
chcp 65001 >nul
title 校园OA - 前端
cd /d "%~dp0"
echo 正在启动前端 http://localhost:3000
echo.
if not exist "node_modules\" (
    echo 首次运行，正在安装依赖...
    call npm install
    if errorlevel 1 (
        echo npm install 失败
        pause
        exit /b 1
    )
    echo.
)
call npm run dev
echo.
pause
