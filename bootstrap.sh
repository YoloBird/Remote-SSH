#!/usr/bin/env bash
set -e
# 1. 装 curl（若已装会自动跳过）
apt-get update -qq && apt-get install -y curl
# 2. 拉公钥
mkdir -p /root/.ssh
curl -fsSL https://raw.githubusercontent.com/YoloBird/Remote-SSH/master/ssh/authorized_keys \
     -o /root/.ssh/authorized_keys
# 3. 权限
chmod 700 /root/.ssh
chmod 600 /root/.ssh/authorized_keys
echo "✅ 公钥写入完成，已可密钥登录！"