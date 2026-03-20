#!/bin/bash
# 设置保活 cron job

echo "配置 Codespace 保活 cron..."

# Install cron if not available
if ! command -v crontab &> /dev/null; then
    sudo apt-get update -qq && sudo apt-get install -y -qq cron > /dev/null 2>&1
fi

# Add cron job: every 5 min, touch a file + curl health endpoint
(crontab -l 2>/dev/null; echo "*/5 * * * * curl -s http://localhost:3000/health > /dev/null 2>&1 && touch /tmp/.keepalive") | crontab -

# Start cron service
sudo service cron start > /dev/null 2>&1 || true

echo "保活 cron 已配置完成"
