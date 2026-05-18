@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

title 校园OA - 数据库初始化

set "SCRIPT_DIR=%~dp0"
set "SQL_FILE=%SCRIPT_DIR%school_oa.sql"
set "CONFIG_FILE=%SCRIPT_DIR%db-config.bat"

REM ---------- 默认配置（可被 db-config.bat 覆盖）----------
set "DB_HOST=localhost"
set "DB_PORT=3306"
set "DB_USER=root"
set "DB_PASS=123456"
set "DB_NAME=school_oa"
set "MYSQL_BIN="

if exist "%CONFIG_FILE%" (
    call "%CONFIG_FILE%"
) else (
    echo [提示] 未找到 db-config.bat，使用默认账号 root / 123456
    echo        若不一致，请复制 db-config.example.bat 为 db-config.bat 并修改
    echo.
)

echo ============================================
echo        校园 OA 数据库一键初始化
echo ============================================
echo  项目目录: %SCRIPT_DIR%
echo  数据库名: %DB_NAME%
echo  账号用户: %DB_USER%
echo ============================================
echo.

if not exist "%SQL_FILE%" (
    echo [错误] 找不到 SQL 文件: %SQL_FILE%
    pause
    exit /b 1
)

REM ---------- 查找 mysql 命令 ----------
set "MYSQL_CMD="

if defined MYSQL_BIN (
    if exist "%MYSQL_BIN%\mysql.exe" (
        set "MYSQL_CMD=%MYSQL_BIN%\mysql.exe"
    )
)

if not defined MYSQL_CMD (
    where mysql >nul 2>&1
    if !errorlevel! equ 0 (
        set "MYSQL_CMD=mysql"
    )
)

if not defined MYSQL_CMD (
    for %%P in (
        "C:\Program Files\MySQL\MySQL Server 8.4\bin"
        "C:\Program Files\MySQL\MySQL Server 8.0\bin"
        "C:\Program Files\MySQL\MySQL Server 5.7\bin"
        "C:\xampp\mysql\bin"
        "C:\phpstudy_pro\Extensions\MySQL8.0.12\bin"
    ) do (
        if exist %%P\mysql.exe (
            set "MYSQL_CMD=%%~P\mysql.exe"
            goto :found_mysql
        )
    )
)

:found_mysql
if not defined MYSQL_CMD (
    echo [错误] 未找到 mysql 命令。
    echo.
    echo 请任选一种方式：
    echo   1. 将 MySQL 的 bin 目录加入系统 PATH
    echo   2. 在 db-config.bat 中设置 MYSQL_BIN=你的mysql安装目录\bin
    echo.
    pause
    exit /b 1
)

echo [信息] 使用 MySQL: %MYSQL_CMD%
echo.

REM ---------- 测试连接 ----------
echo [1/3] 测试数据库连接...
"%MYSQL_CMD%" -h%DB_HOST% -P%DB_PORT% -u%DB_USER% -p%DB_PASS% -e "SELECT 1;" >nul 2>&1
if errorlevel 1 (
    echo [错误] 无法连接 MySQL，请检查：
    echo   - MySQL 服务是否已启动
    echo   - db-config.bat 中的用户名、密码是否正确
    echo   - 后端 application.yml 中的密码需与此处一致
    echo.
    pause
    exit /b 1
)
echo        连接成功
echo.

REM ---------- 执行 SQL ----------
echo [2/3] 导入数据库结构与初始数据（可能需要几秒）...
"%MYSQL_CMD%" -h%DB_HOST% -P%DB_PORT% -u%DB_USER% -p%DB_PASS% --default-character-set=utf8mb4 < "%SQL_FILE%"
if errorlevel 1 (
    echo.
    echo [错误] SQL 导入失败，请查看上方报错信息。
    pause
    exit /b 1
)
echo        导入完成
echo.

REM ---------- 验证表 ----------
echo [3/3] 验证数据表...
"%MYSQL_CMD%" -h%DB_HOST% -P%DB_PORT% -u%DB_USER% -p%DB_PASS% -D%DB_NAME% -e "SHOW TABLES;" 2>nul
if errorlevel 1 (
    echo [警告] 导入完成但无法列出表，请手动检查数据库 %DB_NAME%
) else (
    echo.
    echo ============================================
    echo   初始化成功！
    echo ============================================
    echo   数据库: %DB_NAME%
    echo   默认登录: admin / 123456
    echo.
    echo   接下来请启动：
    echo     后端  oa-backend  -^> mvn spring-boot:run
    echo     前端  oa-frontend -^> npm install ^&^& npm run dev
    echo ============================================
)

echo.
pause
endlocal
