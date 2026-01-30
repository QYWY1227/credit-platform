#!/bin/bash

# 全程高速平台 - 浏览器预览启动脚本

echo "🚀 全程高速 - 银行大公司数字化导航平台"
echo "=========================================="
echo ""
echo "正在启动浏览器预览..."
echo ""

# 获取脚本所在目录
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 打开主页面
open "$SCRIPT_DIR/index.html"

echo "✅ 主页面已在浏览器中打开！"
echo ""
echo "📖 使用指南："
echo "  1. 查看三阶段业务流程（贷前、贷中、贷后）"
echo "  2. 点击节点展开多层级内容"
echo "  3. 点击右上角'🛒 工具集市'进入二级页面"
echo "  4. 点击用户信息进入用户中心"
echo ""
echo "💡 提示："
echo "  - 使用搜索栏快速查找内容"
echo "  - 双击节点查看详细信息"
echo "  - 在工具集市页面点击节点可录入创意"
echo ""
echo "📂 其他页面："
echo "  - 工具集市: open $SCRIPT_DIR/module-detail.html"
echo "  - 用户中心: open $SCRIPT_DIR/user-center.html"
echo ""
echo "=========================================="
