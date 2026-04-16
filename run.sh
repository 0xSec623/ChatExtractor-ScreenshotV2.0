#!/bin/bash
# ChatExtractor-Screenshot Version 启动脚本

echo "🚀 启动 ChatExtractor-Screenshot..."
echo ""

# 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "❌ 未找到 Python3，请先安装"
    exit 1
fi

# 检查 ADB
if ! command -v adb &> /dev/null; then
    echo "❌ 未找到 ADB，请先安装 Android Debug Bridge"
    echo "   Linux: sudo apt install adb"
    echo "   macOS: brew install android-platform-tools"
    exit 1
fi

# 运行主程序
cd "$(dirname "$0")"
python3 main.py
