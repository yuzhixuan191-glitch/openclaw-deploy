# OpenClaw 个人 AI 助手 - Codespace 一键部署

## 这是什么？

[OpenClaw](https://github.com/openclaw/openclaw) 是一个开源的个人 AI 助手，支持通过 Web UI、Telegram、Discord 等渠道与 AI 对话。本仓库预配置了 GitHub Codespace 环境，让你一键启动。

## 快速开始（3 步完成）

### 第 1 步：启动 Codespace

点击下方按钮，GitHub 会自动创建运行环境：

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/yuzhixuan191-glitch/openclaw-deploy?quickstart=1)

等待环境创建完成（约 3-5 分钟），安装脚本会自动运行。

### 第 2 步：配置 AI Provider

在 Codespace 终端中运行：

```bash
bash scripts/configure-qwen.sh
```

在设置向导中填写：
| 设置项 | 填写内容 |
|--------|---------|
| Provider Type | **OpenAI (Compatible)** |
| API Base URL | `https://dashscope.aliyuncs.com/compatible-mode/v1` |
| API Key | 你的 DashScope API Key |
| Model | `qwen-plus`（推荐） |

### 第 3 步：启动 OpenClaw

```bash
bash scripts/start.sh
```

Codespace 会自动转发端口 3000，点击弹出的 URL 即可在浏览器中使用 OpenClaw Web UI。

## 保活机制

本部署内置了 Codespace 保活机制，每 5 分钟发送活动信号，防止因空闲自动关闭。

**重要提示：**
- GitHub Codespace 免费账户每月有 120 核心小时额度
- 即使有保活机制，建议在 GitHub Settings → Codespaces 中将 idle timeout 设为最大值（240 分钟）
- 如需真正的 24/7 运行，建议使用 [Railway 部署](https://railway.com/deploy/openclaw-moltbotclawdbot-autonomous-ai-a)（月费约 $5-10）

## 文件说明

```
.devcontainer/
  devcontainer.json    # Codespace 环境配置
scripts/
  setup.sh             # 自动安装 OpenClaw
  start.sh             # 启动服务
  configure-qwen.sh    # 配置通义千问
  keepalive.sh         # 保活后台进程
  keepalive-setup.sh   # 保活 cron 配置
```

## 通义千问免费额度

通义千问（Qwen）提供免费试用额度：
- 前往 [DashScope 控制台](https://dashscope.console.aliyun.com/) 注册
- 新用户通常有免费 token 额度
- `qwen-turbo` 最省额度，`qwen-plus` 效果更好

## 常见问题

**Q: Codespace 多久会自动关闭？**
A: 默认 30 分钟无活动关闭。保活脚本会延长，但建议在 GitHub Settings 中调到 240 分钟。

**Q: 能用其他 AI 模型吗？**
A: 可以。OpenClaw 支持 Claude、GPT、Gemini 等。在设置向导中选择对应 Provider 即可。

**Q: 手机上怎么用？**
A: 直接用手机浏览器访问 Codespace 提供的 URL，或配置 Telegram Bot 后在 Telegram 中使用。
