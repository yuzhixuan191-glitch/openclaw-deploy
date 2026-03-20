#!/bin/bash
# Codespace 保活机制
# 每 5 分钟发送一次活动信号，防止 Codespace 因空闲自动关闭

echo "[keepalive] 保活服务已启动 (PID: $$)"
echo "[keepalive] 每 5 分钟发送一次活动信号"

while true; do
    # Method 1: Touch a file to generate filesystem activity
    touch /tmp/.codespace-keepalive-$(date +%s)

    # Method 2: Make a lightweight HTTP request to self
    curl -s http://localhost:3000/health > /dev/null 2>&1 || true

    # Method 3: Git activity (lightweight)
    cd /workspaces/openclaw-deploy 2>/dev/null && git status > /dev/null 2>&1 || true

    # Clean old keepalive files (keep last 10)
    ls -t /tmp/.codespace-keepalive-* 2>/dev/null | tail -n +10 | xargs rm -f 2>/dev/null || true

    echo "[keepalive] $(date '+%Y-%m-%d %H:%M:%S') - 活动信号已发送"

    # Sleep 5 minutes
    sleep 300
done
