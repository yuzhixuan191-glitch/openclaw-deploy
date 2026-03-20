#!/bin/bash
set -e

echo "=========================================="
echo "  OpenClaw 自动安装脚本"
echo "=========================================="

# 1. Install OpenClaw via official method
echo "[1/4] 安装 OpenClaw..."
if ! command -v openclaw &> /dev/null; then
    curl -fsSL https://get.openclaw.ai | bash
    # Add to PATH
    export PATH="$HOME/.openclaw/bin:$PATH"
    echo 'export PATH="$HOME/.openclaw/bin:$PATH"' >> ~/.bashrc
fi

echo "[2/4] OpenClaw 安装完成"

# 2. Create config directory
echo "[3/4] 准备配置目录..."
mkdir -p "$HOME/.openclaw"

# 3. Set up keep-alive cron job
echo "[4/4] 配置保活机制..."
bash /workspaces/openclaw-deploy/scripts/keepalive-setup.sh

echo "=========================================="
echo "  安装完成！运行 start.sh 启动服务"
echo "=========================================="
