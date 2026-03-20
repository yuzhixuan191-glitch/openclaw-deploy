#!/bin/bash
set -e

echo "=========================================="
echo "  启动 OpenClaw 服务"
echo "=========================================="

export PATH="$HOME/.openclaw/bin:$PATH"

# Start keep-alive in background
echo "[1/2] 启动保活机制..."
nohup bash /workspaces/openclaw-deploy/scripts/keepalive.sh &> /tmp/keepalive.log &
echo "  保活 PID: $!"

# Start OpenClaw
echo "[2/2] 启动 OpenClaw..."
echo ""
echo "============================================"
echo "  OpenClaw 正在启动中..."
echo "  Web UI 将在端口 3000 上可用"
echo "  Codespace 会自动转发端口并提供公开 URL"
echo "============================================"
echo ""

# Launch OpenClaw gateway (foreground)
openclaw start 2>&1 || {
    echo ""
    echo "[提示] 如果 OpenClaw 尚未完成初始配置，"
    echo "请运行: openclaw setup"
    echo "然后重新运行此脚本"
}
