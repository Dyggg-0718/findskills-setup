#!/bin/bash
# findskills 工具安装与配置脚本
# 在新项目克隆后运行此脚本即可使用 findskills
#
# 使用方法:
#   方式1（交互式）: bash scripts/setup-findskills.sh
#   方式2（环境变量）: FINDSKILLS_KEY="你的key" bash scripts/setup-findskills.sh
#
# 首次安装会在浏览器中完成交互式认证

set -e

CONFIG_DIR="$HOME/.findskills"
CONFIG_FILE="$CONFIG_DIR/config.json"

echo "🔧 正在配置 findskills..."

# 如果通过环境变量提供了 API Key
if [ -n "$FINDSKILLS_KEY" ]; then
  mkdir -p "$CONFIG_DIR"
  cat > "$CONFIG_FILE" <<EOF
{
  "api_key": "$FINDSKILLS_KEY"
}
EOF
  echo "✅ 已从环境变量 FINDSKILLS_KEY 写入配置"
  echo "   配置文件: $CONFIG_FILE"
  exit 0
fi

# 检查是否已有配置
if [ -f "$CONFIG_FILE" ]; then
  echo "✅ findskills 已配置 ($CONFIG_FILE)"
  echo "   如需重新认证请删除该文件后再运行"
  exit 0
fi

# 交互式认证（首次使用）
echo "🚀 首次使用，启动浏览器进行认证..."
npx findskills auth

echo ""
echo "✅ findskills 配置完成！"
