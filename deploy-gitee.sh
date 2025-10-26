#!/bin/bash

# Gitee Pages 部署脚本
# 专为国内用户优化

echo "🚀 Gitee Pages 部署指南"
echo "================================"
echo ""

# 检查颜色支持
if [ -t 1 ]; then
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    NC='\033[0m'
else
    RED=''
    GREEN=''
    YELLOW=''
    BLUE=''
    NC=''
fi

echo -e "${GREEN}✅ 检测到您在中国境内，推荐使用Gitee Pages${NC}"
echo ""

echo -e "${BLUE}📋 Gitee Pages 部署步骤：${NC}"
echo ""

echo -e "${YELLOW}第1步：注册Gitee账户${NC}"
echo "  • 访问: https://gitee.com"
echo "  • 使用手机号或邮箱注册"
echo "  • 完成实名认证（推荐）"
echo ""

echo -e "${YELLOW}第2步：创建仓库${NC}"
echo "  • 仓库名称: personal-portfolio"
echo "  • 选择'公开'仓库"
echo "  • 勾选'使用Readme文件初始化'"
echo ""

echo -e "${YELLOW}第3步：上传文件${NC}"
echo "  • 方法一：网页直接上传（推荐新手）"
echo "    - 进入仓库 → 上传文件 → 拖拽所有项目文件"
echo "  • 方法二：Git命令上传（推荐开发者）"
echo "    - git clone 仓库地址"
echo "    - 复制文件到仓库目录"
echo "    - git add . && git commit -m '初始提交'"
echo "    - git push origin master"
echo ""

echo -e "${YELLOW}第4步：启用Gitee Pages${NC}"
echo "  • 进入仓库 → 服务 → Gitee Pages"
echo "  • 部署分支: master"
echo "  • 部署目录: / (根目录)"
echo "  • 点击'启动'"
echo ""

echo -e "${YELLOW}第5步：获取访问链接${NC}"
echo "  • 等待1-5分钟部署完成"
echo "  • 访问地址: https://你的用户名.gitee.io/personal-portfolio"
echo ""

echo -e "${GREEN}📁 需要上传的文件清单：${NC}"
echo "  • index.html (主网页)"
echo "  • 制作毕业照.png (毕业照片)" 
echo "  • 制作职业介绍图片.png (职业照片)"
echo "  • README.md (项目说明)"
echo "  • LICENSE (许可证)"
echo "  • 其他配置文件"
echo ""

echo -e "${BLUE}💡 实用提示：${NC}"
echo "  • 确保所有图片文件已上传"
echo "  • 文件名避免使用中文和特殊字符"
echo "  • 部署完成后清除浏览器缓存测试"
echo "  • 国内访问速度会比GitHub快很多"
echo ""

echo -e "${YELLOW}🔧 快速命令参考：${NC}"
cat << 'EOF'
# Git上传命令参考
git clone https://gitee.com/你的用户名/personal-portfolio.git
cd personal-portfolio
cp -r /当前项目路径/* .
git add .
git commit -m "部署个人介绍网页"
git push origin master
EOF

echo ""
echo -e "${GREEN}🎯 部署完成后：${NC}"
echo "  • 将Gitee Pages链接分享给招聘方"
echo "  • 可以在简历中附上网页链接"
echo "  • 支持手机、电脑多设备访问"
echo ""

echo -e "${BLUE}需要更多帮助？${NC}"
echo "  • 查看详细指南: cat gitee-pages-guide.md"
echo "  • 访问Gitee官方文档"
echo "  • 或联系技术支持"
echo ""

echo -e "${GREEN}✅ 部署指南生成完成！开始行动吧！${NC}"