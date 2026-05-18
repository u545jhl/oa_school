@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo        校园 OA 系统 - 一键启动
echo ============================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start.ps1"
if errorlevel 1 (
    echo.
    echo [失败] 请根据上方提示检查 Java / Maven / Node 是否已安装。
)
echo.
pause
