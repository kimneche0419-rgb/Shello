# 👋 Shello

**한국어** · [English](README.en.md) · [中文](README.zh.md)

**아이콘과 이모지로 설명해 주고, 내 컴퓨터의 AI가 도와주는 zsh 터미널 도우미**

`/` 한 번이면 메뉴가 뜨고, 모르는 건 `?`로 물어보면 됩니다.
AI는 [Ollama](https://ollama.com)로 **내 컴퓨터에서** 돌아가서 인터넷 전송이나 비용이 없습니다.

```
👋 11/28 22:30  ·  🧰 /tools  ·  📖 /help  ·  🤖 /ai  ·  ⌨️ / 를 누르면 메뉴

⌨️  ↑↓ 이동 · Enter 선택 · 글자 입력=거르기 · Esc 취소
  ▶ /tools         🔧 설치된 도구 보기
    /settings      ⚙️  설정 (언어·AI 모델·이모지)
    /save          💾 명령 저장 (이름 입력)
    /saved         📋 저장한 명령 목록
    /run           ▶️  저장한 명령 실행
    /ai            🤖 AI 전용 모드 켜기/끄기
```

---

## ✅ 준비사항

| 필요한 것 | 용도 | 확인 방법 |
|---|---|---|
| 🍎 **macOS** + **zsh** | 기본 셸 (macOS 기본값) | `echo $SHELL` → `/bin/zsh` |
| 🐍 **Python 3** | AI 응답 처리 | `python3 --version` |
| 🦙 **Ollama** | 로컬 AI 실행 | `ollama --version` |
| 🧠 **AI 모델** | 기본: `qwen2.5-coder:3b` (약 1.9GB) | `ollama list` |
| ✨ (선택) Oh My Zsh + Powerlevel10k | 예쁜 프롬프트 | 없어도 동작 |

AI 모델 받기:

```sh
ollama pull qwen2.5-coder:3b
```

> 💡 AI 없이도 `/tools`, `/save`, `/run`, `/` 메뉴는 그대로 쓸 수 있습니다.

---

## 📦 설치

### 1️⃣ 준비물 설치 (처음 한 번)

```sh
# 🐍 Python 3 — 이미 있으면 건너뛰기
python3 --version || xcode-select --install

# 🦙 Ollama — https://ollama.com/download 에서 앱을 받아 실행하거나, Homebrew가 있다면:
brew install ollama

# 🧠 AI 모델 받기 (약 1.9GB)
ollama pull qwen2.5-coder:3b
```

### 2️⃣ Shello 설치 — 둘 중 하나

**⚡ 방법 A: 한 줄 설치**

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/install.sh | zsh
```

**📁 방법 B: 저장소 받아서 설치** (코드를 먼저 보고 싶을 때)

```sh
git clone https://github.com/kimneche0419-rgb/Shello.git
cd Shello
zsh install.sh
```

### 3️⃣ 적용

```sh
exec zsh
```

`👋 날짜 · 🧰 /tools · 📖 /help · 🤖 /ai` 인사가 보이면 성공입니다. 언어는 `/settings`에서 바꾸세요.

설치 스크립트는
1. `shello.zsh`를 `~/.shello.zsh`로 복사하고
2. `~/.zshrc` 끝에 한 줄을 추가하고 (기존 파일은 `~/.zshrc.bak-shello-*`로 백업, 이미 있으면 건너뜀)
3. 준비사항을 점검해 줍니다.

### 🛠️ 직접 설치 (스크립트 없이)

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/shello.zsh -o ~/.shello.zsh
echo '[[ -t 0 && -t 1 && -f ~/.shello.zsh ]] && source ~/.shello.zsh' >> ~/.zshrc
exec zsh
```

### 🔄 업데이트

설치 명령을 다시 실행하면 됩니다. 설정과 저장한 명령(`~/.config/shello/`)은 그대로 유지됩니다.

```sh
curl -fsSL https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/install.sh | zsh && exec zsh
```

### 🗑️ 삭제

`~/.zshrc`에서 `.shello.zsh` 줄을 지우고, 아래를 실행하세요.

```sh
rm ~/.shello.zsh && rm -r ~/.config/shello
```

---

## 🚀 사용 방법

### ⌨️ `/` 메뉴
빈 줄에서 `/`를 누르면 메뉴가 뜹니다.
- **↑ ↓ / Tab** 이동 · **Enter** 실행 · **글자 입력** 거르기 (`sav` → `/save`, `/saved`) · **Esc** 닫기
- 저장한 명령도 메뉴에 나와 바로 실행할 수 있습니다.
- 줄에 글자가 있을 땐 `/`가 평소처럼 입력됩니다 (`cd ~/Desktop` 같은 경로 OK).

### 📋 명령어

| 명령 | 설명 |
|---|---|
| 🧰 `/tools` | 설치된 도구를 ✅/❌ 로 보기 |
| ⚙️ `/settings` | 설정 메뉴 (아래 참고) |
| 💾 `/save 이름 [명령]` | 명령 저장. 명령을 생략하면 **방금 실행한 명령** 저장 |
| 📋 `/saved` | 저장한 명령 목록 |
| ▶️ `/run 이름` | 저장한 명령 실행 (Tab 으로 이름 자동완성) |
| 🗑️ `/unsave 이름` | 저장한 명령 삭제 |
| 🤖 `/ai` | AI 전용 모드 켜기/끄기 |
| 📖 `/help` | 도움말 |
| ❓ `? 질문` | AI에게 한 번 묻기 — `? 폴더 용량 보는 법` |
| 🔍 `why` | 방금 실패한 명령의 이유와 해결법 (명령을 한 번 더 실행하니 주의) |
| 🪄 `howto 할일` | 할 일을 명령어로 만들어 줌 → `y` 를 눌러야 실행 |

### 🤖 AI 전용 모드
`/ai`를 켜면 입력줄 옆에 `[🤖 AI]`가 표시되고, **그냥 말하듯** 입력하면 AI가 답합니다.
- 앞의 대화를 기억합니다.
- 셸 명령은 앞에 `$` 를 붙이세요: `$ ls -la`
- `/` 명령은 그대로 동작합니다. 끄려면 다시 `/ai`.

### ⚙️ 설정 (`/settings`)

| 항목 | 값 |
|---|---|
| 🖥️ 화면 언어 | 한국어 · English · 中文 |
| 💬 AI 답변 언어 | 한국어 · English · 中文 |
| 🦙 AI 모델 | 설치된 Ollama 모델 중 선택 |
| 😀 이모지 | `on` · `off` |
| ⚠️ 실패 안내 | `on` · `off` |
| 👋 시작 인사 | `on` · `off` |

파일 위치:

| 파일 | 내용 |
|---|---|
| `~/.config/shello/config` | 설정 |
| `~/.config/shello/commands.tsv` | 저장한 명령 |
| `~/.config/shello/tools` | 내 도구 추가 (선택) |

내 도구를 `/tools`에 추가하려면 `~/.config/shello/tools`에 한 줄씩 적으세요 (아이콘|명령|한국어|English|中文):

```
🧩|mytool|내 도구 설명|My tool|我的工具
```

---

## 🛡️ 안전

- AI가 제안한 명령은 **자동 실행되지 않습니다** (`howto`는 `y` 확인 필요).
- 위험한 명령은 AI가 ⚠️ 로 표시합니다. 그래도 실행 전 꼭 읽어 보세요.
- 모든 AI 처리는 `localhost`의 Ollama에서만 이루어집니다.

---

## 📄 저작권

Copyright © 2026 [kimneche0419-rgb](https://github.com/kimneche0419-rgb)

[MIT License](LICENSE)로 배포됩니다 — 자유롭게 사용·수정·배포할 수 있으며, 저작권 표시와 라이선스 문구를 함께 포함해 주세요.
