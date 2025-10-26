#!/bin/bash

# 个人介绍网页部署脚本
# 作者：黄十一

echo "🚀 开始部署个人介绍网页..."

# 检查是否安装了必要的工具
check_command() {
    if ! command -v $1 &> /dev/null; then
        echo "❌ 未安装 $1，请先安装"
        return 1
    fi
    echo "✅ $1 已安装"
}

# 检查Git
check_command git || exit 1

# 显示部署选项
echo ""
echo "📋 请选择部署平台："
echo "1. GitHub Pages (推荐)"
echo "2. Vercel"
echo "3. Netlify"
echo "4. 全部部署指南"
echo ""

read -p "请输入选项编号 (1-4): " choice

case $choice in
    1)
        echo ""
        echo "📖 GitHub Pages 部署指南："
        echo "1. 访问 https://github.com 创建新仓库"
        echo "2. 仓库名称建议：personal-portfolio"
        echo "3. 上传所有文件到仓库"
        echo "4. 进入仓库 Settings → Pages"
        echo "5. Source 选择 'Deploy from a branch'"
        echo "6. Branch 选择 'main', 文件夹选择 '/'"
        echo "7. 保存后等待几分钟，访问：https://[用户名].github.io/[仓库名]"
        echo ""
        echo "💡 提示：确保所有图片文件已正确上传"
        ;;
    2)
        echo ""
        echo "📖 Vercel 部署指南："
        echo "1. 访问 https://vercel.com"
        echo "2. 使用GitHub账号登录"
        echo "3. 点击 'New Project'"
        echo "4. 导入您的GitHub仓库"
        echo "5. 点击 'Deploy'"
        echo "6. 获得类似 https://your-project.vercel.app 的链接"
        echo ""
        echo "💡 提示：Vercel支持自动部署，代码更新后自动重新部署"
        ;;
    3)
        echo ""
        echo "📖 Netlify 部署指南："
        echo "1. 访问 https://netlify.com"
        echo "2. 拖拽项目文件夹到部署区域"
        echo "3. 或连接GitHub仓库自动部署"
        echo "4. 获得自定义域名链接"
        echo ""
        echo "💡 提示：Netlify提供免费自定义域名和HTTPS"
        ;;
    4)
        echo ""
        echo "📚 完整部署指南："
        echo ""
        echo "🌟 GitHub Pages (最稳定)："
        echo "   - 完全免费"
        echo "   - 每月100GB带宽"
        echo "   - 支持自定义域名"
        echo "   - 部署地址：https://[用户名].github.io/[仓库名]"
        echo ""
        echo "🚀 Vercel (最快部署)："
        echo "   - 自动部署"
        echo "   - 全球CDN"
        echo "   - 支持预览部署"
        echo "   - 部署地址：https://[项目名].vercel.app"
        echo ""
        echo "🎯 Netlify (功能最全)："
        echo "   - 拖拽部署"
        echo "   - 表单处理"
        echo "   - 支持Serverless函数"
        echo "   - 部署地址：https://[随机名].netlify.app"
        echo ""
        echo "📋 通用部署步骤："
        echo "1. 创建对应平台账户"
        echo "2. 上传项目文件"
        echo "3. 配置部署设置"
        echo "4. 获取访问链接"
        echo "5. 测试网站功能"
        echo ""
        echo "🔧 技术支持："
        echo "- 检查浏览器控制台错误信息"
        "- 确保所有资源文件路径正确"
        "- 测试在不同设备上的显示效果"
        ;;
    *)
        echo "❌ 无效选项"
        exit 1
        ;;
esac

echo ""
echo "✅ 部署指南已生成！"
echo "📁 项目文件已准备就绪，可以开始部署了。"
echo ""
echo "💡 提示：部署前建议先在本地测试：python3 start_server.py"