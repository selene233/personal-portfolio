# 部署指南

## GitHub Pages 部署步骤

### 1. 创建GitHub仓库
1. 访问 [GitHub](https://github.com)
2. 点击右上角 "+" 号，选择 "New repository"
3. 输入仓库名称（如：personal-portfolio）
4. 选择 "Public"（公开）
5. 勾选 "Add a README file"
6. 点击 "Create repository"

### 2. 上传文件到GitHub
1. 在仓库页面，点击 "Add file" → "Upload files"
2. 将项目所有文件拖拽到上传区域
3. 填写提交信息（如：Initial commit）
4. 点击 "Commit changes"

### 3. 启用GitHub Pages
1. 进入仓库设置（Settings）
2. 左侧菜单选择 "Pages"
3. 在 "Source" 部分选择 "Deploy from a branch"
4. 分支选择 "main"，文件夹选择 "/ (root)"
5. 点击 "Save"

### 4. 访问您的网站
- 等待几分钟后，访问：`https://[您的GitHub用户名].github.io/[仓库名]`
- 例如：`https://huangshiyi.github.io/personal-portfolio`

## 其他部署选项

### Vercel 部署
1. 访问 [Vercel](https://vercel.com)
2. 使用GitHub账号登录
3. 点击 "New Project"
4. 导入您的GitHub仓库
5. 点击 "Deploy"
6. 获得类似 `https://your-project.vercel.app` 的链接

### Netlify 部署
1. 访问 [Netlify](https://netlify.com)
2. 拖拽项目文件夹到部署区域
3. 或连接GitHub仓库自动部署
4. 获得自定义域名链接

## 自定义域名（可选）

如果您有自己的域名：
1. 在域名服务商处添加CNAME记录
2. 在GitHub Pages/Vercel/Netlify设置中配置自定义域名
3. 等待DNS生效（通常需要几分钟到几小时）

## 注意事项

- GitHub Pages 有每月100GB带宽限制，对于个人简历网站完全足够
- 确保所有图片文件已正确上传
- 如果页面显示异常，检查浏览器控制台错误信息
- 建议定期更新内容并重新部署

## 技术支持

如果遇到部署问题，可以：
1. 检查GitHub Pages构建状态
2. 查看浏览器控制台错误信息
3. 搜索相关部署教程
4. 联系技术支持