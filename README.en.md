# 👋 Shello

[한국어](README.md) · **English** · [中文](README.zh.md)

**A zsh terminal helper that explains things with icons and emoji, and lets a local AI lend a hand.**

Press `/` for a menu, ask anything with `?`.
The AI runs **on your own machine** via [Ollama](https://ollama.com), so nothing is sent to the internet and it costs nothing.

```
👋 11/28 22:30  ·  🧰 /tools  ·  📖 /help  ·  🤖 /ai  ·  ⌨️ press / for menu

⌨️  ↑↓ move · Enter select · type to filter · Esc cancel
  ▶ /tools         🔧 show installed tools
    /settings      ⚙️  language · AI model · emoji
    /save          💾 save a command
    /saved         📋 list saved commands
    /run           ▶️  run a saved command
    /ai            🤖 AI-only mode on/off
```

---

## ✅ Requirements

| What | Why | Check |
|---|---|---|
| 🍎 **macOS** + **zsh** | Default shell on macOS | `echo $SHELL` → `/bin/zsh` |
| 🐍 **Python 3** | Handles AI responses | `python3 --version` |
| 🦙 **Ollama** | Runs the local AI | `ollama --version` |
| 🧠 **AI model** | Default: `qwen2.5-coder:3b` (~1.9 GB) | `ollama list` |
| ✨ (optional) Oh My Zsh + Powerlevel10k | Pretty prompt | Works without it |

Get the AI model:

```sh
ollama pull qwen2.5-coder:3b
```

> 💡 `/tools`, `/save`, `/run` and the `/` menu work even without the AI.

---

## 📦 Install

### 1️⃣ Install the requirements (once)

```sh
# 🐍 Python 3 — skip if you already have it
python3 --version || xcode-select --install

# 🦙 Ollama — download the app from https://ollama.com/download, or with Homebrew:
brew install ollama

# 🧠 Get the AI model (~1.9 GB)
ollama pull qwen2.5-coder:3b
```

### 2️⃣ Install Shello — pick one

**⚡ Option A: one-line install**

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/install.sh | zsh
```

**📁 Option B: clone and install** (if you want to read the code first)

```sh
git clone https://github.com/kimneche0419-rgb/Shello.git
cd Shello
zsh install.sh
```

### 3️⃣ Apply

```sh
exec zsh
```

If you see the `👋 date · 🧰 /tools · 📖 /help · 🤖 /ai` greeting, you're done. Change the language in `/settings`.

The installer
1. copies `shello.zsh` to `~/.shello.zsh`,
2. adds one line to the end of `~/.zshrc` (backs up the old file as `~/.zshrc.bak-shello-*`; skipped if already there),
3. checks the requirements.

### 🛠️ Manual install (no script)

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/shello.zsh -o ~/.shello.zsh
echo '[[ -t 0 && -t 1 && -f ~/.shello.zsh ]] && source ~/.shello.zsh' >> ~/.zshrc
exec zsh
```

### 🔄 Update

Run the install command again. Your settings and saved commands (`~/.config/shello/`) are kept.

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/install.sh | zsh && exec zsh
```

### 🗑️ Uninstall

Remove the `.shello.zsh` line from `~/.zshrc`, then run:

```sh
rm ~/.shello.zsh && rm -r ~/.config/shello
```

---

## 🚀 Usage

### ⌨️ The `/` menu
Press `/` on an empty line.
- **↑ ↓ / Tab** move · **Enter** run · **type** to filter (`sav` → `/save`, `/saved`) · **Esc** close
- Saved commands show up in the menu too.
- When the line already has text, `/` types normally (paths like `cd ~/Desktop` are fine).

### 📋 Commands

| Command | What it does |
|---|---|
| 🧰 `/tools` | Show installed tools with ✅/❌ |
| ⚙️ `/settings` | Settings menu (see below) |
| 💾 `/save name [command]` | Save a command. Without a command, saves **the last one you ran** |
| 📋 `/saved` | List saved commands |
| ▶️ `/run name` | Run a saved command (Tab completes the name) |
| 🗑️ `/unsave name` | Delete a saved command |
| 🤖 `/ai` | AI-only mode on/off |
| 📖 `/help` | Help |
| ❓ `? question` | Ask the AI once — `? how do I see folder sizes` |
| 🔍 `why` | Explains why the last command failed (it re-runs the command once — be careful) |
| 🪄 `howto task` | Turns a task into a command → runs only after you press `y` |

### 🤖 AI-only mode
Turn on `/ai` and a `[🤖 AI]` tag appears next to the input. Just **type in plain words**.
- It remembers the conversation.
- Prefix shell commands with `$`: `$ ls -la`
- `/` commands still work. Run `/ai` again to leave.

### ⚙️ Settings (`/settings`)

| Item | Values |
|---|---|
| 🖥️ UI language | 한국어 · English · 中文 |
| 💬 AI reply language | 한국어 · English · 中文 |
| 🦙 AI model | Any installed Ollama model |
| 😀 Emoji | `on` · `off` |
| ⚠️ Failure hint | `on` · `off` |
| 👋 Welcome line | `on` · `off` |

Files:

| File | Contents |
|---|---|
| `~/.config/shello/config` | Settings |
| `~/.config/shello/commands.tsv` | Saved commands |
| `~/.config/shello/tools` | Your own tools (optional) |

To add your own tools to `/tools`, put one per line in `~/.config/shello/tools` (icon|command|Korean|English|Chinese):

```
🧩|mytool|내 도구 설명|My tool|我的工具
```

---

## 🛡️ Safety

- Commands suggested by the AI are **never run automatically** (`howto` asks for `y`).
- The AI marks dangerous commands with ⚠️. Still, read before you run.
- All AI processing happens only in Ollama on `localhost`.

---

## 📄 Copyright

Copyright © 2026 [kimneche0419-rgb](https://github.com/kimneche0419-rgb)

Released under the [MIT License](LICENSE) — free to use, modify and distribute, as long as the copyright notice and license text are included.
