#!/bin/bash
# OpenClaw 快速配置脚本 - 使用通义千问（DashScope）
set -e

export PATH="$HOME/.openclaw/bin:$PATH"

echo "=========================================="
echo "  配置 OpenClaw + 通义千问"
echo "=========================================="

# Check if OpenClaw is installed
if ! command -v openclaw &> /dev/null; then
    echo "错误: OpenClaw 未安装，请先运行 setup.sh"
    exit 1
fi

# Configure with DashScope (Qwen) - OpenAI-compatible endpoint
echo ""
echo "正在配置 AI Provider..."
echo "使用通义千问 (DashScope) OpenAI 兼容接口"
echo ""

# DashScope provides an OpenAI-compatible API
# Endpoint: https://dashscope.aliyuncs.com/compatible-mode/v1
# This allows OpenClaw to use Qwen models via the OpenAI provider type

cat << 'EOF'
===================================================
 请在 OpenClaw 设置向导中选择以下配置:

 Provider Type:  OpenAI (Compatible)
 API Base URL:   https://dashscope.aliyuncs.com/compatible-mode/v1
 API Key:        你的 DashScope API Key
 Model:          qwen-plus (推荐) 或 qwen-turbo (更快)

 可用模型列表:
   - qwen-turbo      (快速，适合日常对话)
   - qwen-plus       (平衡，推荐)
   - qwen-max        (最强，消耗更多额度)
===================================================
EOF

echo ""
echo "启动 OpenClaw 交互式设置..."
echo "请按照上方提示填写配置信息"
echo ""

# Launch the setup wizard
openclaw setup
