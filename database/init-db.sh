#!/usr/bin/env bash
# 校园 OA 数据库一键初始化（macOS / Linux）

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="${SCRIPT_DIR}/school_oa.sql"
CONFIG_FILE="${SCRIPT_DIR}/db-config.sh"

DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-root}"
DB_PASS="${DB_PASS:-123456}"
DB_NAME="${DB_NAME:-school_oa}"
MYSQL_BIN="${MYSQL_BIN:-}"

if [[ -f "$CONFIG_FILE" ]]; then
  # shellcheck source=/dev/null
  source "$CONFIG_FILE"
else
  echo "[提示] 未找到 db-config.sh，使用默认账号 root / 123456"
  echo "       可复制 db-config.example.sh 为 db-config.sh 后修改"
  echo
fi

echo "============================================"
echo "       校园 OA 数据库一键初始化"
echo "============================================"
echo " 项目目录: ${SCRIPT_DIR}"
echo " 数据库名: ${DB_NAME}"
echo " 账号用户: ${DB_USER}"
echo "============================================"
echo

if [[ ! -f "$SQL_FILE" ]]; then
  echo "[错误] 找不到 SQL 文件: ${SQL_FILE}"
  exit 1
fi

find_mysql() {
  if [[ -n "$MYSQL_BIN" && -x "${MYSQL_BIN}/mysql" ]]; then
    echo "${MYSQL_BIN}/mysql"
    return 0
  fi
  if command -v mysql >/dev/null 2>&1; then
    command -v mysql
    return 0
  fi
  return 1
}

MYSQL_CMD="$(find_mysql || true)"
if [[ -z "$MYSQL_CMD" ]]; then
  echo "[错误] 未找到 mysql 命令，请安装 MySQL 或将 bin 目录加入 PATH"
  exit 1
fi

echo "[信息] 使用 MySQL: ${MYSQL_CMD}"
echo

echo "[1/3] 测试数据库连接..."
if ! "${MYSQL_CMD}" -h"${DB_HOST}" -P"${DB_PORT}" -u"${DB_USER}" -p"${DB_PASS}" -e "SELECT 1;" >/dev/null 2>&1; then
  echo "[错误] 无法连接 MySQL，请检查服务、账号密码及 db-config.sh"
  exit 1
fi
echo "       连接成功"
echo

echo "[2/3] 导入数据库结构与初始数据..."
"${MYSQL_CMD}" -h"${DB_HOST}" -P"${DB_PORT}" -u"${DB_USER}" -p"${DB_PASS}" \
  --default-character-set=utf8mb4 < "${SQL_FILE}"
echo "       导入完成"
echo

echo "[3/3] 验证数据表..."
"${MYSQL_CMD}" -h"${DB_HOST}" -P"${DB_PORT}" -u"${DB_USER}" -p"${DB_PASS}" -D"${DB_NAME}" -e "SHOW TABLES;"

echo
echo "============================================"
echo "  初始化成功！"
echo "============================================"
echo "  数据库: ${DB_NAME}"
echo "  默认登录: admin / 123456"
echo
echo "  接下来请启动："
echo "    后端  cd oa-backend && mvn spring-boot:run"
echo "    前端  cd oa-frontend && npm install && npm run dev"
echo "============================================"
