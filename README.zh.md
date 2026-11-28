# 👋 Shello

[한국어](README.md) · [English](README.en.md) · **中文**

**用图标和表情符号来说明、由本机 AI 提供帮助的 zsh 终端助手**

按一下 `/` 就会弹出菜单，不懂的就用 `?` 来问。
AI 通过 [Ollama](https://ollama.com) **在你自己的电脑上**运行，不会把数据发到网上，也不花钱。

```
👋 11/28 22:30  ·  🧰 /tools  ·  📖 /help  ·  🤖 /ai  ·  ⌨️ 按 / 打开菜单

⌨️  ↑↓ 移动 · Enter 选择 · 输入文字筛选 · Esc 取消
  ▶ /tools         🔧 查看已安装的工具
    /settings      ⚙️  设置 (语言·AI 模型·表情)
    /save          💾 保存命令 (输入名称)
    /saved         📋 已保存的命令
    /run           ▶️  执行已保存的命令
    /ai            🤖 开关 AI 专用模式
```

---

## ✅ 准备事项

| 需要的东西 | 用途 | 检查方法 |
|---|---|---|
| 🍎 **macOS** + **zsh** | 默认 shell（macOS 默认） | `echo $SHELL` → `/bin/zsh` |
| 🐍 **Python 3** | 处理 AI 回答 | `python3 --version` |
| 🦙 **Ollama** | 运行本地 AI | `ollama --version` |
| 🧠 **AI 模型** | 默认：`qwen2.5-coder:3b`（约 1.9GB） | `ollama list` |
| ✨（可选）Oh My Zsh + Powerlevel10k | 漂亮的提示符 | 没有也能用 |

下载 AI 模型：

```sh
ollama pull qwen2.5-coder:3b
```

> 💡 没有 AI 也可以使用 `/tools`、`/save`、`/run` 和 `/` 菜单。

---

## 📦 安装

### 1️⃣ 安装准备事项（只需一次）

```sh
# 🐍 Python 3 —— 已有则跳过
python3 --version || xcode-select --install

# 🦙 Ollama —— 从 https://ollama.com/download 下载应用，或使用 Homebrew：
brew install ollama

# 🧠 下载 AI 模型（约 1.9GB）
ollama pull qwen2.5-coder:3b
```

### 2️⃣ 安装 Shello —— 二选一

**⚡ 方法 A：一行安装**

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/install.sh | zsh
```

**📁 方法 B：下载仓库后安装**（想先看代码时）

```sh
git clone https://github.com/kimneche0419-rgb/Shello.git
cd Shello
zsh install.sh
```

### 3️⃣ 生效

```sh
exec zsh
```

看到 `👋 日期 · 🧰 /tools · 📖 /help · 🤖 /ai` 问候就说明成功了。语言可以在 `/settings` 中更改。

安装脚本会
1. 把 `shello.zsh` 复制到 `~/.shello.zsh`，
2. 在 `~/.zshrc` 末尾加一行（原文件备份为 `~/.zshrc.bak-shello-*`；已存在则跳过），
3. 检查准备事项。

### 🛠️ 手动安装（不用脚本）

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/shello.zsh -o ~/.shello.zsh
echo '[[ -t 0 && -t 1 && -f ~/.shello.zsh ]] && source ~/.shello.zsh' >> ~/.zshrc
exec zsh
```

### 🔄 更新

再次运行安装命令即可。设置和已保存的命令（`~/.config/shello/`）会保留。

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/install.sh | zsh && exec zsh
```

### 🗑️ 卸载

从 `~/.zshrc` 删除 `.shello.zsh` 那一行，然后执行：

```sh
rm ~/.shello.zsh && rm -r ~/.config/shello
```

---

## 🚀 使用方法

### ⌨️ `/` 菜单
在空行按 `/` 就会弹出菜单。
- **↑ ↓ / Tab** 移动 · **Enter** 执行 · **输入文字** 筛选（`sav` → `/save`、`/saved`）· **Esc** 关闭
- 已保存的命令也会出现在菜单里，可以直接执行。
- 行里已有文字时，`/` 照常输入（`cd ~/Desktop` 这样的路径没问题）。

### 📋 命令

| 命令 | 说明 |
|---|---|
| 🧰 `/tools` | 用 ✅/❌ 查看已安装的工具 |
| ⚙️ `/settings` | 设置菜单（见下文） |
| 💾 `/save 名称 [命令]` | 保存命令。省略命令时保存**刚才执行的命令** |
| 📋 `/saved` | 已保存的命令列表 |
| ▶️ `/run 名称` | 执行已保存的命令（Tab 自动补全名称） |
| 🗑️ `/unsave 名称` | 删除已保存的命令 |
| 🤖 `/ai` | 开关 AI 专用模式 |
| 📖 `/help` | 帮助 |
| ❓ `? 问题` | 问 AI 一次 —— `? 怎么查看文件夹大小` |
| 🔍 `why` | 解释刚才失败的原因和解决办法（会再执行一次该命令，请注意） |
| 🪄 `howto 要做的事` | 把要做的事变成命令 → 按 `y` 才会执行 |

### 🤖 AI 专用模式
打开 `/ai` 后，输入行旁边会显示 `[🤖 AI]`，**像聊天一样**输入即可。
- 会记住前面的对话。
- shell 命令前面加 `$`：`$ ls -la`
- `/` 命令照常可用。再次输入 `/ai` 关闭。

### ⚙️ 设置（`/settings`）

| 项目 | 值 |
|---|---|
| 🖥️ 界面语言 | 한국어 · English · 中文 |
| 💬 AI 回答语言 | 한국어 · English · 中文 |
| 🦙 AI 模型 | 从已安装的 Ollama 模型中选择 |
| 😀 表情符号 | `on` · `off` |
| ⚠️ 失败提示 | `on` · `off` |
| 👋 启动问候 | `on` · `off` |

文件位置：

| 文件 | 内容 |
|---|---|
| `~/.config/shello/config` | 设置 |
| `~/.config/shello/commands.tsv` | 已保存的命令 |
| `~/.config/shello/tools` | 添加自己的工具（可选） |

要在 `/tools` 中添加自己的工具，请在 `~/.config/shello/tools` 中每行写一个（图标|命令|韩语|英语|中文）：

```
🧩|mytool|내 도구 설명|My tool|我的工具
```

---

## 🛡️ 安全

- AI 建议的命令**不会自动执行**（`howto` 需要按 `y` 确认）。
- AI 会用 ⚠️ 标出危险命令。执行前请务必看一遍。
- 所有 AI 处理都只在 `localhost` 的 Ollama 中进行。

---

## 📄 版权

Copyright © 2026 [kimneche0419-rgb](https://github.com/kimneche0419-rgb)

以 [MIT 许可证](LICENSE) 发布 —— 可以自由使用、修改和分发，但请保留版权声明和许可证文本。
