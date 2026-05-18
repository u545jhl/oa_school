@echo off
REM 复制本文件为 db-config.bat 后，按你的 MySQL 环境修改下面几项

set "DB_HOST=localhost"
set "DB_PORT=3306"
set "DB_USER=root"
set "DB_PASS=123456"
set "DB_NAME=school_oa"

REM 若 mysql 不在系统 PATH 中，请填写完整路径（不要带 mysql.exe）
REM 例如: C:\Program Files\MySQL\MySQL Server 8.0\bin
set "MYSQL_BIN="
