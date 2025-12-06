#!/bin/sh
set -e

# 安装缺失的 libgomp1 库
echo "正在安装 libgomp1 库..."
apt-get update && \
apt-get install -y --no-install-recommends libgomp1 && \
rm -rf /var/lib/apt/lists/*

echo "✅ 库安装完成，启动服务..."
# 启动服务
exec python start_server.py

