#!/usr/bin/env sh
set -e

COMPOSE_FILE="docker-compose.local.yml"

if [ ! -f "$COMPOSE_FILE" ]; then
  echo "未找到 ${COMPOSE_FILE}，请先在项目根目录创建它。"
  exit 1
fi

echo "==> 使用 ${COMPOSE_FILE} 进行本地测试（构建 + 启动）"
docker-compose -f "${COMPOSE_FILE}" up --build
