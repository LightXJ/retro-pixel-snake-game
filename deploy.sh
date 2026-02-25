#!/bin/bash

echo "🎮 复古像素风贪吃蛇游戏部署工具"
echo "================================"
echo ""

# 检查是否安装了必要的工具
check_dependencies() {
    if ! command -v npm &> /dev/null; then
        echo "❌ 请先安装 Node.js (https://nodejs.org/)"
        exit 1
    fi
}

# 使用 Surge 部署
deploy_with_surge() {
    echo "🚀 使用 Surge 部署..."
    
    # 检查 surge 是否安装
    if ! command -v surge &> /dev/null; then
        echo "📦 正在安装 Surge..."
        npm install -g surge
    fi
    
    echo "🌐 正在部署网站..."
    surge . --domain retro-pixel-snake.surge.sh
    
    echo ""
    echo "✅ 部署完成！游戏地址：http://retro-pixel-snake.surge.sh"
    echo "💡 提示：你可以修改 deploy.sh 中的域名来自定义地址"
}

# 使用 serve 本地预览
local_preview() {
    echo "🔍 本地预览模式..."
    
    if ! command -v npx &> /dev/null; then
        echo "❌ 请先安装 Node.js (https://nodejs.org/)"
        exit 1
    fi
    
    echo "🌐 正在启动本地服务器..."
    echo "📝 请在浏览器中访问: http://localhost:3000"
    echo "💡 提示：按 Ctrl+C 停止服务器"
    echo ""
    
    npx serve .
}

# 主菜单
main_menu() {
    echo "请选择部署方式："
    echo "1) 使用 Surge 部署到互联网（免费）"
    echo "2) 本地预览（仅自己可见）"
    echo "3) 查看部署指南"
    echo ""
    
    read -p "请输入选项 (1-3): " choice
    
    case $choice in
        1)
            check_dependencies
            deploy_with_surge
            ;;
        2)
            local_preview
            ;;
        3)
            cat DEPLOYMENT_GUIDE.md
            ;;
        *)
            echo "❌ 无效选项，请重新选择"
            main_menu
            ;;
    esac
}

# 显示欢迎信息
echo "欢迎使用贪吃蛇游戏部署工具！"
echo "这个工具可以帮助你快速将游戏发布到互联网。"
echo ""

# 检查当前目录是否有 index.html
if [ ! -f "index.html" ]; then
    echo "❌ 错误：当前目录没有找到 index.html 文件"
    echo "请确保在正确的项目目录中运行此脚本"
    exit 1
fi

# 启动主菜单
main_menu

echo ""
echo "🎯 部署工具执行完成！"