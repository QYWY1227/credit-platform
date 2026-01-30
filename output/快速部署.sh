#!/bin/bash

# 全程高速平台 - 快速部署到Netlify

echo "🚀 全程高速平台 - 快速部署工具"
echo "=========================================="
echo ""

# 检查是否安装了netlify-cli
if ! command -v netlify &> /dev/null; then
    echo "⚠️  未检测到 Netlify CLI"
    echo ""
    echo "请选择安装方式："
    echo "  1. 使用 npm 安装（推荐）"
    echo "  2. 手动部署（无需安装）"
    echo ""
    read -p "请输入选项 (1/2): " choice

    if [ "$choice" = "1" ]; then
        echo ""
        echo "正在安装 Netlify CLI..."
        npm install -g netlify-cli
        echo "✅ 安装完成！"
    else
        echo ""
        echo "📖 手动部署步骤："
        echo "  1. 访问 https://app.netlify.com/drop"
        echo "  2. 拖拽文件夹到页面："
        echo "     /Users/qywyq/credit-platform-project/output"
        echo "  3. 等待30秒完成部署"
        echo "  4. 获取分享链接"
        echo ""
        echo "是否现在打开 Netlify Drop 页面？(y/n)"
        read -p "> " open_choice
        if [ "$open_choice" = "y" ]; then
            open https://app.netlify.com/drop
        fi
        exit 0
    fi
fi

# 切换到output目录
cd /Users/qywyq/credit-platform-project/output

echo ""
echo "📦 准备部署文件..."
echo "   目录: $(pwd)"
echo ""

# 部署到Netlify
echo "🚀 正在部署到 Netlify..."
echo ""

netlify deploy --prod --dir=.

echo ""
echo "=========================================="
echo "✅ 部署完成！"
echo ""
echo "📋 后续步骤："
echo "  1. 复制上方显示的 Website URL"
echo "  2. 在URL后面添加 /index.html"
echo "  3. 分享完整链接给他人"
echo ""
echo "💡 提示："
echo "  - 链接格式: https://xxx.netlify.app/index.html"
echo "  - 可以在 Netlify 控制台自定义域名"
echo "  - 链接永久有效，可长期使用"
echo ""
echo "=========================================="
