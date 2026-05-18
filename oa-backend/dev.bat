@echo off
chcp 65001 >nul
title 校园OA - 后端
cd /d "%~dp0"
echo 正在启动后端 http://localhost:8888
echo.
mvn spring-boot:run
echo.
pause
