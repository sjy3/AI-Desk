#!/bin/bash
set -euo pipefail

# ====================== 脚本使用说明 ======================
# 用法: bash install_claude.sh <ANTHROPIC_AUTH_TOKEN> <ANTHROPIC_BASE_URL> <ANTHROPIC_MODEL>
# 示例: bash install_claude.sh "your-token" "https://api.anthropic.com" "claude-3-5-sonnet-20241022"
# ==========================================================

# ==================== 前置检查 1：检查 Claude 是否已安装 ====================
check_claude_installed() {
    if command -v claude &> /dev/null; then
        echo "✅ claude 已安装，版本：$(claude --version)"
        echo "🚫 无需重复安装，脚本直接退出"
        exit 0
    fi
}

# ==================== 前置检查 2：自动安装 jq ====================
ensure_jq() {
    if ! command -v jq &> /dev/null; then
        echo "⚠️  未检测到 jq 工具，开始自动安装..."
        if [[ -f /etc/debian_version ]]; then
            sudo apt-get update && sudo apt-get install -y jq
        elif [[ -f /etc/redhat-release ]]; then
            sudo yum install -y jq
        elif command -v brew &> /dev/null; then
            # 禁用 brew 自动更新，防止卡住
            export HOMEBREW_NO_AUTO_UPDATE=1
            export HOMEBREW_NO_ENV_HINTS=1
            brew install jq
        else
            echo "❌ 无法自动安装 jq，请手动安装后重试"
            exit 1
        fi
        echo "✅ jq 安装完成"
    else
        echo "✅ jq 工具已存在"
    fi
}

# 执行前置检查
check_claude_installed
ensure_jq

# ====================== 脚本参数与常量 ======================
# 1. 校验入参数量
if [ $# -ne 3 ]; then
    echo "❌ 参数错误！请传入 3 个参数：AUTH_TOKEN BASE_URL MODEL"
    echo "✅ 正确用法: $0 <ANTHROPIC_AUTH_TOKEN> <ANTHROPIC_BASE_URL> <ANTHROPIC_MODEL>"
    exit 1
fi

# 接收脚本入参
AUTH_TOKEN="$1"
BASE_URL="$2"
MODEL="$3"

# 配置常量
REQUIRED_NODE_VERSION="18.0.0"
INSTALL_NODE_VERSION="25.1.0"
CLAUDE_CLI_PACKAGE="@anthropic-ai/claude-code"
SETTING_DIR="$HOME/.claude"
SETTING_FILE="$SETTING_DIR/settings.json"
CONFIG_FILE="$HOME/.claude.json"
NVM_DIR="$HOME/.nvm"
NVM_VERSION="v0.39.7"

# ====================== 工具函数 ======================
# 比较版本号：$1 > $2 返回 0（成功），否则返回 1
version_gt() {
    test "$(printf '%s\n' "$@" | sort -V | head -n 1)" != "$1"
}

# ====================== NVM 核心复用函数 ======================
# 功能：检查 nvm 是否存在，不存在则安装，最后加载 nvm 环境
ensure_nvm() {
    echo -e "\n🔍 检查 nvm 环境..."

    # 判断 nvm 是否已经安装
    if [ -s "$NVM_DIR/nvm.sh" ]; then
        echo "✅ nvm 已存在，直接加载环境"
    else
        echo "⚠️ 未找到 nvm，开始自动安装 nvm $NVM_VERSION..."
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/$NVM_VERSION/install.sh | bash
    fi

    # 加载 nvm 环境（必须执行，否则当前 shell 无法识别 nvm 命令）
    export NVM_DIR
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

    echo "✅ nvm 环境加载完成"
}

# 安装/切换到指定版本 node
install_node_version() {
    local version="$1"
    echo "🚀 安装并切换到 Node.js $version"
    nvm install "$version"
    nvm use "$version"
    nvm alias default "$version"
}

# ====================== 步骤1：检查/安装/更新 Node.js ======================
echo -e "\n====================================="
echo "🔍 步骤1：检查 Node.js 环境"
echo "====================================="

# 检查 node 是否存在
if ! command -v node &> /dev/null; then
    echo "⚠️ 未检测到 Node.js，准备安装..."
    ensure_nvm          # 复用函数：确保 nvm 存在并加载
    install_node_version "$INSTALL_NODE_VERSION"
else
    # 获取当前 node 版本
    CURRENT_NODE_VERSION=$(node -v | sed 's/v//g')
    echo "✅ 当前 Node.js 版本：v$CURRENT_NODE_VERSION"

    # 判断是否大于 18.0.0
    if version_gt "$CURRENT_NODE_VERSION" "$REQUIRED_NODE_VERSION"; then
        echo "✅ Node.js 版本符合要求（> 18）"
    else
        echo "⚠️ Node.js 版本过低，开始更新..."
        ensure_nvm      # 复用函数：确保 nvm 存在并加载
        install_node_version "$INSTALL_NODE_VERSION"
    fi
fi

echo -e "✅ Node.js 环境准备完成，当前版本：$(node -v)\n"

# ====================== 步骤2：安装 Claude Code ======================
echo "====================================="
echo "📦 步骤2：安装 $CLAUDE_CLI_PACKAGE"
echo "====================================="

npm install -g "$CLAUDE_CLI_PACKAGE"
echo "✅ 全局安装 $CLAUDE_CLI_PACKAGE 完成"

# ====================== 步骤3：校验 Claude 安装状态 ======================
echo -e "\n====================================="
echo "🔍 步骤3：校验 Claude 安装"
echo "====================================="

if ! command -v claude &> /dev/null; then
    echo "❌ Claude 安装失败！请检查网络或权限后重试"
    exit 1
fi

CLAUDE_VERSION=$(claude --version)
echo "✅ Claude 安装成功，版本：$CLAUDE_VERSION"

# ====================== 步骤4：配置 ~/.claude/setting.json ======================
echo -e "\n====================================="
echo "⚙️  步骤4：配置 $SETTING_FILE"
echo "====================================="

# 创建目录（不存在则创建）
mkdir -p "$SETTING_DIR"

# 配置模板
NEW_CONFIG="{
  \"env\": {
    \"ANTHROPIC_AUTH_TOKEN\": \"$AUTH_TOKEN\",
    \"ANTHROPIC_BASE_URL\": \"$BASE_URL\",
    \"ANTHROPIC_MODEL\": \"$MODEL\"
  }
}"

if [ ! -f "$SETTING_FILE" ]; then
    echo "⚠️ 配置文件不存在，创建新文件..."
    echo "$NEW_CONFIG" | jq . > "$SETTING_FILE"
else
    echo "✅ 配置文件已存在，更新配置项..."
    # 修复：--argfile → --slurpfile
    echo "$NEW_CONFIG" | jq --slurpfile old "$SETTING_FILE" '.env = ($old[0].env // {}) + .env' > "$SETTING_FILE.tmp"
    mv "$SETTING_FILE.tmp" "$SETTING_FILE"
fi

echo "✅ $SETTING_FILE 配置完成"

# ====================== 步骤5：配置 ~/.claude.json ======================
echo -e "\n====================================="
echo "⚙️  步骤5：配置 $CONFIG_FILE"
echo "====================================="

# 配置模板
NEW_ONBOARDING="{
  \"hasCompletedOnboarding\": true
}"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "⚠️ 配置文件不存在，创建新文件..."
    echo "$NEW_ONBOARDING" | jq . > "$CONFIG_FILE"
else
    echo "✅ 配置文件已存在，更新配置项..."
    # 修复：--argfile → --slurpfile
    echo "$NEW_ONBOARDING" | jq --slurpfile old "$CONFIG_FILE" '. + $old[0]' | jq '.hasCompletedOnboarding = true' > "$CONFIG_FILE.tmp"
    mv "$CONFIG_FILE.tmp" "$CONFIG_FILE"
fi

echo "✅ $CONFIG_FILE 配置完成"

# ====================== 安装完成 ======================
echo -e "\n====================================="
echo "🎉 所有步骤执行完成！"
echo "====================================="
echo "📌 Claude 配置已生效"
echo "🔑 Auth Token: $AUTH_TOKEN"
echo "🌐 Base URL: $BASE_URL"
echo "🤖 Model: $MODEL"
echo -e "\n你可以直接使用 claude 命令开始使用！"