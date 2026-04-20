#!/bin/bash
# OpenClaw Starter Setup Script
# 一键初始化 Hal Stack 🦞 工作区

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ASSETS_DIR="$SCRIPT_DIR/../assets"
DATE=$(date +%Y-%m-%d)

echo "🦞 OpenClaw Starter"
echo "=================="
echo ""

# Check if running in OpenClaw workspace
if [ ! -f "$PWD/SOUL.md" ] && [ ! -f "$PWD/AGENTS.md" ]; then
    echo "⚠️  未检测到现有工作区文件，将在当前目录创建新工作区"
    read -p "继续? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "📁 创建核心文件..."

# Copy templates with date substitution
for file in AGENTS.md SOUL.md USER.md SESSION-STATE.md HEARTBEAT.md TOOLS.md; do
    if [ ! -f "$PWD/$file" ]; then
        sed "s/{{DATE}}/$DATE/g" "$ASSETS_DIR/${file}.template" > "$PWD/$file"
        echo "  ✓ $file"
    else
        echo "  ⚠️  $file 已存在，跳过"
    fi
done

echo ""
echo "📁 创建 memory/ 目录..."
mkdir -p "$PWD/memory"

if [ ! -f "$PWD/memory/working-buffer.md" ]; then
    sed "s/{{DATE}}/$DATE/g" "$ASSETS_DIR/working-buffer.md.template" > "$PWD/memory/working-buffer.md"
    echo "  ✓ memory/working-buffer.md"
fi

if [ ! -f "$PWD/memory/heartbeat-state.json" ]; then
    cp "$ASSETS_DIR/heartbeat-state.json.template" "$PWD/memory/heartbeat-state.json"
    echo "  ✓ memory/heartbeat-state.json"
fi

echo ""
echo "📁 创建 ~/self-improving/ 目录..."
mkdir -p "$HOME/self-improving/projects"
mkdir -p "$HOME/self-improving/domains"
mkdir -p "$HOME/self-improving/archive"

for file in memory.md corrections.md index.md heartbeat-state.md; do
    if [ ! -f "$HOME/self-improving/$file" ]; then
        sed "s/{{DATE}}/$DATE/g" "$ASSETS_DIR/self-improving/${file}.template" > "$HOME/self-improving/$file"
        echo "  ✓ ~/self-improving/$file"
    else
        echo "  ⚠️  ~/self-improving/$file 已存在，跳过"
    fi
done

echo ""
echo "=================="
echo "✅ 初始化完成！"
echo ""
echo "📝 下一步："
echo "   1. 编辑 SOUL.md — 定义你的 AI 性格"
echo "   2. 编辑 USER.md — 填写你的信息"
echo "   3. 阅读 AGENTS.md — 了解 WAL 协议"
echo ""
echo "🚀 可选增强："
echo "   skillhub install memory-tiering"
echo "   skillhub install context-monitor"
echo "   skillhub install heartbeat-manager"
echo ""
echo "🦞 Hal Stack 已就绪！"