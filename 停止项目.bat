@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo        校园 OA 系统 - 停止服务
echo ============================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\stop.ps1"
echo.
pause
