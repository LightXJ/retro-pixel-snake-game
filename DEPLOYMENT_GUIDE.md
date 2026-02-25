# 复古像素风贪吃蛇游戏发布指南

本指南提供了多种将游戏发布到互联网的方法，让其他人可以访问和玩你的游戏。

## 方法一：GitHub Pages（推荐）

GitHub Pages 是免费的静态网站托管服务，非常适合托管游戏项目。

### 步骤：

1. **创建 GitHub 账号**（如果你还没有）
   - 访问 [GitHub.com](https://github.com) 并注册

2. **创建新仓库**
   - 点击右上角的 "+" 图标，选择 "New repository"
   - 仓库名称可以是 "retro-pixel-snake-game"
   - 选择 "Public"（公开）
   - 点击 "Create repository"

3. **上传项目文件**
   - 在新仓库页面，点击 "Upload files"
   - 拖拽所有项目文件（index.html 和其他相关文件）到上传区域
   - 滚动到底部，点击 "Commit changes"

4. **启用 GitHub Pages**
   - 进入仓库的 "Settings" 选项卡
   - 向下滚动到 "GitHub Pages" 部分
   - 在 "Source" 下拉菜单中选择 "main" 或 "master" 分支
   - 点击 "Save"
   - 几分钟后，页面会刷新并显示你的游戏网址

5. **分享你的游戏**
   - 复制显示的网址，分享给其他人

## 方法二：Netlify

Netlify 提供简单的拖放式部署，非常适合静态网站。

### 步骤：

1. **创建 Netlify 账号**
   - 访问 [Netlify.com](https://www.netlify.com) 并注册

2. **部署网站**
   - 登录后，点击 "New site from Git"
   - 选择 "Deploy manually"
   - 拖放你的项目文件夹到指定区域
   - 等待部署完成

3. **获取网址**
   - 部署完成后，Netlify 会提供一个随机生成的网址
   - 你可以点击 "Site settings" 自定义域名（可选）

## 方法三：Vercel

Vercel 是另一个流行的静态网站托管平台。

### 步骤：

1. **创建 Vercel 账号**
   - 访问 [Vercel.com](https://vercel.com) 并注册

2. **导入项目**
   - 登录后，点击 "New Project"
   - 你可以选择从 GitHub 导入或直接上传文件
   - 按照提示完成部署

## 方法四：Surge（最简单）

Surge 是一个极其简单的静态网站发布工具。

### 步骤：

1. **安装 Surge**
   - 打开终端或命令提示符
   - 运行：`npm install -g surge`（需要先安装 Node.js）

2. **发布网站**
   - 进入你的项目文件夹
   - 运行：`surge`
   - 按照提示输入邮箱和密码（首次使用）
   - 确认项目路径
   - 可以使用默认域名或输入自定义域名
   - 完成后，Surge 会提供你的网站地址

## 方法五：Firebase Hosting

Firebase Hosting 提供可靠的托管服务，适合未来扩展。

### 步骤：

1. **创建 Firebase 账号**
   - 访问 [Firebase.google.com](https://firebase.google.com) 并登录

2. **创建项目**
   - 点击 "Get started"
   - 按照提示创建新项目

3. **安装 Firebase CLI**
   - 运行：`npm install -g firebase-tools`

4. **初始化项目**
   - 在项目文件夹中运行：`firebase login`
   - 然后运行：`firebase init`
   - 选择 "Hosting"
   - 按照提示完成配置

5. **部署**
   - 运行：`firebase deploy`
   - 完成后，Firebase 会提供你的网站地址

## 移动设备访问

游戏已经支持触摸屏控制，部署后可以通过移动设备浏览器访问和游玩。

## 自定义域名（可选）

如果你有自己的域名，可以将其指向你部署的网站。每种托管服务都有详细的自定义域名设置指南。

## 发布后测试

发布完成后，请在不同设备和浏览器上测试游戏，确保一切正常运行。

---

祝你发布顺利！如果遇到任何问题，可以参考各平台的官方文档或寻求帮助。