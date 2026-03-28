# 推送到 GitHub 指南

在你的终端（不是这里）执行以下步骤：

## 步骤 1：确保 GitHub CLI 已安装并登录

```bash
# 安装 gh（如果没有）
brew install gh        # macOS
# 或
sudo apt install gh    # Ubuntu/Debian

# 登录
gh auth login
```

## 步骤 2：创建远程仓库并推送

```bash
# 进入项目目录（解压后的路径）
cd naming-master

# 一行命令搞定：创建仓库 + 推送
gh repo create naming-master --public --source=. --remote=origin --push
```

如果你想创建私有仓库：
```bash
gh repo create naming-master --private --source=. --remote=origin --push
```

## 步骤 3：验证

```bash
gh repo view --web
```

浏览器会打开你的仓库页面。

## 不用 gh 的备选方案

```bash
# 1. 手动在 GitHub 网页上创建空仓库（不要勾选 README/LICENSE）
# 2. 然后执行：
git remote add origin https://github.com/cheyne13/naming-master.git
git push -u origin main
```

## 安装到 Claude Code

推送完成后，任何人都可以这样安装：

```bash
git clone https://github.com/cheyne13/naming-master.git
cd naming-master
./install.sh
```
