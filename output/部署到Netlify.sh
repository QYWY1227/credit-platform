#!/bin/bash

# 全程高速平台 - Netlify 部署指南

echo "🚀 全程高速平台 - Netlify 部署"
echo "=========================================="
echo ""
echo "📦 准备部署文件..."
echo ""

# 创建部署包
DEPLOY_DIR="/Users/qywyq/credit-platform-project/output"
ZIP_FILE="/Users/qywyq/credit-platform-project/全程高速-部署包.zip"

echo "正在打包文件..."
cd "$DEPLOY_DIR"
zip -r "$ZIP_FILE" index.html module-detail.html user-center.html

echo "✅ 打包完成！"
echo ""
echo "📂 部署包位置："
echo "   $ZIP_FILE"
echo ""
echo "=========================================="
echo "🌐 部署步骤（2种方式）："
echo ""
echo "【方式1：Netlify Drop（最简单，无需注册）】"
echo "  1. 访问：https://app.netlify.com/drop"
echo "  2. 拖拽整个 output 文件夹到页面"
echo "  3. 等待30秒完成部署"
echo "  4. 获得链接：https://xxx.netlify.app/index.html"
echo ""
echo "【方式2：使用压缩包】"
echo "  1. 访问：https://app.netlify.com/drop"
echo "  2. 拖拽压缩包：全程高速-部署包.zip"
echo "  3. 等待30秒完成部署"
echo "  4. 获得链接"
echo ""
echo "=========================================="
echo ""
echo "是否现在打开 Netlify Drop 页面？(y/n)"
read -p "> " choice

if [ "$choice" = "y" ] || [ "$choice" = "Y" ]; then
    echo ""
    echo "正在打开 Netlify Drop..."
    open https://app.netlify.com/drop
    echo ""
    echo "同时打开 output 文件夹..."
    open "$DEPLOY_DIR"
    echo ""
    echo "✅ 已打开！请将 output 文件夹拖拽到浏览器页面。"
else
    echo ""
    echo "稍后可以手动访问：https://app.netlify.com/drop"
fi

echo ""
echo "=========================================="
echo "💡 部署后的分享链接格式："
echo ""
echo "   主页面：https://xxx.netlify.app/index.html"
echo "   工具集市：https://xxx.netlify.app/module-detail.html"
echo "   用户中心：https://xxx.netlify.app/user-center.html"
echo ""
echo "所有页面都可以正常跳转！"
echo "=========================================="
