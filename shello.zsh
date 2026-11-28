# Shello — 아이콘·이모지 설명 + 로컬 AI(Ollama) zsh 터미널 도우미
# https://github.com/kimneche0419-rgb/Shello
# Copyright (c) 2026 kimneche0419-rgb. MIT License (LICENSE 참고).
#
#  /          화살표로 고르는 메뉴    /help      도움말
#  /tools     설치된 도구             /settings  설정(언어·모델…)
#  /save      명령 저장               /saved     저장 목록
#  /run 이름  저장한 명령 실행        /ai        AI 전용 모드
#  ? 질문 · why · howto 할일

typeset -g SHELLO_DIR="$HOME/.config/shello"
typeset -g SHELLO_CONF="$SHELLO_DIR/config"
typeset -g SHELLO_CMDS="$SHELLO_DIR/commands.tsv"
typeset -g SHELLO_API="http://localhost:11434/api/generate"
mkdir -p "$SHELLO_DIR"; touch "$SHELLO_CMDS"

# ── 설정 ──────────────────────────────────────────────────
_shello_defaults() {
  typeset -g SHELLO_UI_LANG=ko          # 화면 언어 / UI / 界面: ko | en | zh
  typeset -g SHELLO_AI_LANG=ko          # AI 답변 언어 / AI reply / AI 回答: ko | en | zh
  typeset -g SHELLO_MODEL=qwen2.5-coder:3b
  typeset -g SHELLO_EMOJI=on            # 이모지: on | off
  typeset -g SHELLO_FAIL_HINT=on        # 실패 시 why 안내: on | off
  typeset -g SHELLO_WELCOME=on          # 새 터미널 인사: on | off
}
_shello_load()  { _shello_defaults; [[ -f $SHELLO_CONF ]] && source "$SHELLO_CONF"; }
_shello_write() {
  {
    print "# shello 설정 (/settings 로 바꾸거나 직접 수정)"
    local k; for k in SHELLO_UI_LANG SHELLO_AI_LANG SHELLO_MODEL SHELLO_EMOJI SHELLO_FAIL_HINT SHELLO_WELCOME; do
      print "$k=${(q)${(P)k}}"
    done
  } > "$SHELLO_CONF"
}
_shello_load; [[ -f $SHELLO_CONF ]] || _shello_write
# 예전 설정(ja 등) 정리
[[ $SHELLO_UI_LANG == (ko|en|zh) ]] || SHELLO_UI_LANG=ko
[[ $SHELLO_AI_LANG == (ko|en|zh) ]] || SHELLO_AI_LANG=$SHELLO_UI_LANG

# ── 다국어 문구 (ko · en · zh) ─────────────────────────────
typeset -gA _T_ko _T_en _T_zh
_T_ko=(
  tools_title "내 도구 상태"  missing "설치 안 됨"  thinking "생각 중..."
  no_ollama "ollama가 없습니다."  starting "Ollama 켜는 중..."  ollama_fail "Ollama를 켜지 못했습니다. Ollama 앱을 직접 열어 주세요."
  failed "실패"  type_why "이유가 궁금하면 why 를 입력하세요"  not_found "명령이 없어요."  ask_ai "으로 물어보세요"
  run_q "실행할까요? (y/N) "  canceled "취소"  suggest "제안"
  saved_ok "저장했습니다"  saved_empty "저장된 명령이 없어요. 예: /save 이름 명령어"  saved_title "저장한 명령"
  no_such "그런 이름이 없어요"  deleted "삭제했습니다"  usage "사용법"
  u_save "/save 이름 [명령]"  u_ask "? 질문"  u_howto "howto 할일"
  ai_on "AI 전용 모드 켜짐 — 그냥 말하듯 입력하세요. 명령 실행은 $ 명령, 끄기는 /ai"
  ai_off "AI 전용 모드 꺼짐"  settings_title "설정"  choose "번호를 고르세요 (Enter=끝내기): "  changed "바꿨습니다"
  s_ui "화면 언어"  s_ai "AI 답변 언어"  s_model "AI 모델"  s_emoji "이모지"  s_fail "실패 안내"  s_welcome "시작 인사"  s_reset "기본값으로"
  hello "🧰 /tools  ·  📖 /help  ·  🤖 /ai  ·  ⌨️ / 를 누르면 메뉴"
  menu_hint "⌨️  ↑↓ 이동 · Enter 선택 · 글자 입력=거르기 · Esc 취소"  none "(없음)"
  m_tools "🔧 설치된 도구 보기"  m_settings "⚙️  설정 (언어·AI 모델·이모지)"  m_save "💾 명령 저장 (이름 입력)"
  m_saved "📋 저장한 명령 목록"  m_run "▶️  저장한 명령 실행"  m_unsave "🗑️  저장한 명령 삭제"  m_ai "🤖 AI 전용 모드 켜기/끄기"  m_help "📖 도움말"
  help "
  📖 명령어
  ─────────────────────────────────────────────
  ⌨️  /                 화살표로 고르는 메뉴
  🧰 /tools            설치된 도구 보기
  ⚙️  /settings         설정 (언어·AI 모델·이모지)
  💾 /save 이름 [명령]  명령 저장 (명령 생략 = 방금 쓴 명령)
  📋 /saved            저장한 명령 목록
  ▶️  /run 이름         저장한 명령 실행
  🗑️  /unsave 이름      저장한 명령 삭제
  🤖 /ai               AI 전용 모드 켜기/끄기
  ❓ ? 질문            AI에게 한 번 묻기
  🔍 why               방금 실패한 이유 설명
  🪄 howto 할일         할 일을 명령어로 바꿔줌
  ─────────────────────────────────────────────
"
)
_T_en=(
  tools_title "Installed tools"  missing "not installed"  thinking "thinking..."
  no_ollama "ollama not found."  starting "Starting Ollama..."  ollama_fail "Could not start Ollama. Open the Ollama app."
  failed "Failed"  type_why "type why to see the reason"  not_found "command not found."  ask_ai "to ask AI"
  run_q "Run it? (y/N) "  canceled "Canceled"  suggest "Suggestion"
  saved_ok "Saved"  saved_empty "No saved commands. e.g. /save name command"  saved_title "Saved commands"
  no_such "No such name"  deleted "Deleted"  usage "Usage"
  u_save "/save name [command]"  u_ask "? question"  u_howto "howto task"
  ai_on "AI mode ON — just type in plain words. Run a command with $ cmd, leave with /ai"
  ai_off "AI mode OFF"  settings_title "Settings"  choose "Pick a number (Enter=done): "  changed "Changed"
  s_ui "UI language"  s_ai "AI reply language"  s_model "AI model"  s_emoji "Emoji"  s_fail "Failure hint"  s_welcome "Welcome line"  s_reset "Reset to defaults"
  hello "🧰 /tools  ·  📖 /help  ·  🤖 /ai  ·  ⌨️ press / for menu"
  menu_hint "⌨️  ↑↓ move · Enter select · type to filter · Esc cancel"  none "(none)"
  m_tools "🔧 show installed tools"  m_settings "⚙️  language · AI model · emoji"  m_save "💾 save a command"
  m_saved "📋 list saved commands"  m_run "▶️  run a saved command"  m_unsave "🗑️  delete a saved command"  m_ai "🤖 AI-only mode on/off"  m_help "📖 help"
  help "
  📖 Commands
  ─────────────────────────────────────────────
  ⌨️  /                 pick from a menu with arrow keys
  🧰 /tools            installed tools
  ⚙️  /settings         language · AI model · emoji
  💾 /save name [cmd]  save a command (no cmd = last one)
  📋 /saved            list saved commands
  ▶️  /run name         run a saved command
  🗑️  /unsave name      delete a saved command
  🤖 /ai               AI-only mode on/off
  ❓ ? question         ask AI once
  🔍 why               explain the last failure
  🪄 howto task        turn a task into a command
  ─────────────────────────────────────────────
"
)
_T_zh=(
  tools_title "我的工具状态"  missing "未安装"  thinking "思考中..."
  no_ollama "未找到 ollama。"  starting "正在启动 Ollama..."  ollama_fail "无法启动 Ollama，请手动打开 Ollama 应用。"
  failed "失败"  type_why "想知道原因请输入 why"  not_found "命令不存在。"  ask_ai "来问 AI"
  run_q "要执行吗？(y/N) "  canceled "已取消"  suggest "建议"
  saved_ok "已保存"  saved_empty "没有保存的命令。例：/save 名称 命令"  saved_title "已保存的命令"
  no_such "没有这个名称"  deleted "已删除"  usage "用法"
  u_save "/save 名称 [命令]"  u_ask "? 问题"  u_howto "howto 要做的事"
  ai_on "AI 专用模式已开启 — 像聊天一样输入即可。执行命令用 $ 命令，关闭用 /ai"
  ai_off "AI 专用模式已关闭"  settings_title "设置"  choose "请选择编号 (Enter=结束)："  changed "已更改"
  s_ui "界面语言"  s_ai "AI 回答语言"  s_model "AI 模型"  s_emoji "表情符号"  s_fail "失败提示"  s_welcome "启动问候"  s_reset "恢复默认"
  hello "🧰 /tools  ·  📖 /help  ·  🤖 /ai  ·  ⌨️ 按 / 打开菜单"
  menu_hint "⌨️  ↑↓ 移动 · Enter 选择 · 输入文字筛选 · Esc 取消"  none "(无)"
  m_tools "🔧 查看已安装的工具"  m_settings "⚙️  设置 (语言·AI 模型·表情)"  m_save "💾 保存命令 (输入名称)"
  m_saved "📋 已保存的命令"  m_run "▶️  执行已保存的命令"  m_unsave "🗑️  删除已保存的命令"  m_ai "🤖 开关 AI 专用模式"  m_help "📖 帮助"
  help "
  📖 命令
  ─────────────────────────────────────────────
  ⌨️  /                 用方向键选择的菜单
  🧰 /tools            查看已安装的工具
  ⚙️  /settings         设置 (语言·AI 模型·表情)
  💾 /save 名称 [命令]  保存命令 (省略命令 = 刚才的命令)
  📋 /saved            已保存的命令列表
  ▶️  /run 名称         执行已保存的命令
  🗑️  /unsave 名称      删除已保存的命令
  🤖 /ai               开关 AI 专用模式
  ❓ ? 问题            问 AI 一次
  🔍 why               解释刚才失败的原因
  🪄 howto 要做的事     把要做的事变成命令
  ─────────────────────────────────────────────
"
)
_t() { local v="_T_${SHELLO_UI_LANG}"; print -rn -- "${${(P)v}[$1]:-${_T_ko[$1]}}"; }
_e() { [[ $SHELLO_EMOJI == on ]] && print -rn -- "$1 "; }   # 이모지 on/off

# ── 도구 목록 ──────────────────────────────────────────────
#   아이콘|명령|한국어|English|中文
typeset -ga _SHELLO_TOOLS=(
  "🐍|python3|파이썬 실행 (스크립트·streamlit)|Run Python|运行 Python"
  "📦|pip3|파이썬 패키지 설치|Python packages|安装 Python 包"
  "🟢|node|자바스크립트 실행|Run JavaScript|运行 JavaScript"
  "📦|npm|노드 패키지 설치|Node packages|安装 Node 包"
  "▲|vercel|웹사이트 배포 (Vercel)|Deploy websites|部署网站 (Vercel)"
  "🐙|gh|GitHub 저장소·PR 관리|GitHub CLI|管理 GitHub 仓库·PR"
  "🌿|git|코드 버전 관리|Version control|代码版本管理"
  "🗂️|git-lfs|큰 파일을 git으로 관리|Large files in git|用 git 管理大文件"
  "🐳|docker|컨테이너 실행|Containers|运行容器"
  "🦙|ollama|내 컴퓨터에서 AI 모델 실행|Local AI models|在本机运行 AI 模型"
  "🤖|claude|Claude Code|Claude Code|Claude Code"
  "🍺|brew|맥 프로그램 설치 (Homebrew)|Homebrew|安装 Mac 软件 (Homebrew)"
)
# 내 도구 추가: ~/.config/shello/tools 에 한 줄씩  아이콘|명령|한국어|English|中文
[[ -f $SHELLO_DIR/tools ]] && _SHELLO_TOOLS+=(${(f)"$(grep -v '^#' $SHELLO_DIR/tools | grep '|')"})
_shello_tools() {
  print -P "\n%B$(_e 🧰)$(_t tools_title)%b\n"
  local t f ver
  for t in $_SHELLO_TOOLS; do
    f=("${(@s:|:)t}")
    local desc=$f[3]
    [[ $SHELLO_UI_LANG == en && -n $f[4] ]] && desc=$f[4]
    [[ $SHELLO_UI_LANG == zh ]] && desc=${f[5]:-${f[4]:-$f[3]}}
    if (( $+commands[$f[2]] )); then
      printf "  %s ✅ %-9s %s\n" "$(_e $f[1])" "$f[2]" "$desc"
    else
      printf "  %s ❌ %-9s %s \e[2m(%s)\e[0m\n" "$(_e $f[1])" "$f[2]" "$desc" "$(_t missing)"
    fi
  done
  print
}
tools() { _shello_tools; }

# ── 도움말 ────────────────────────────────────────────────
_shello_help() { print -r -- "$(_t help)"; }
help-me() { _shello_help; }

# ── 설정 메뉴 ─────────────────────────────────────────────
_shello_cycle() {  # 변수 값1 값2 ... → 다음 값으로
  local var=$1; shift; local -a vals=("$@"); local i=${vals[(i)${(P)var}]}
  typeset -g $var=${vals[$(( i % $#vals + 1 ))]}
}
_shello_settings() {
  local c
  while true; do
    print -P "\n%B$(_e ⚙️)$(_t settings_title)%b  %F{244}($SHELLO_CONF)%f"
    local -A LN=(ko "한국어" en "English" zh "中文")
    print "  1) $(_e 🖥️)$(_t s_ui) : $LN[$SHELLO_UI_LANG]   (한국어/English/中文)"
    print "  2) $(_e 💬)$(_t s_ai) : $LN[$SHELLO_AI_LANG]   (한국어/English/中文)"
    print "  3) $(_e 🦙)$(_t s_model) : $SHELLO_MODEL"
    print "  4) $(_e 😀)$(_t s_emoji) : $SHELLO_EMOJI"
    print "  5) $(_e ⚠️)$(_t s_fail) : $SHELLO_FAIL_HINT"
    print "  6) $(_e 👋)$(_t s_welcome) : $SHELLO_WELCOME"
    print "  7) $(_e ♻️)$(_t s_reset)"
    read "c?$(_t choose)"
    case $c in
      1) _shello_cycle SHELLO_UI_LANG ko en zh ;;
      2) _shello_cycle SHELLO_AI_LANG ko en zh ;;
      3) local -a ms=(${(f)"$(ollama list 2>/dev/null | awk 'NR>1{print $1}')"})
         (( $#ms )) || { print "❌ $(_t no_ollama)"; continue; }
         local i=0 m; for m in $ms; do print "     $((++i))) $m"; done
         read "c?   > "; [[ $c == <-> && -n $ms[$c] ]] && SHELLO_MODEL=$ms[$c] ;;
      4) _shello_cycle SHELLO_EMOJI on off ;;
      5) _shello_cycle SHELLO_FAIL_HINT on off ;;
      6) _shello_cycle SHELLO_WELCOME on off ;;
      7) _shello_defaults ;;
      *) break ;;
    esac
    _shello_write; print "  ✔ $(_t changed)"
  done
}

# ── 자주 쓰는 명령 저장 ────────────────────────────────────
typeset -g _SHELLO_LAST_CMD="" _SHELLO_LAST_STATUS=0
_shello_save() {
  local name=$1; shift
  [[ -z $name ]] && { print "$(_t usage): $(_t u_save)"; return 1; }
  local cmd="$*"; [[ -z $cmd ]] && cmd=$_SHELLO_LAST_CMD
  [[ -z $cmd ]] && { print "$(_t usage): $(_t u_save)"; return 1; }
  grep -v "^${name}	" "$SHELLO_CMDS" > "$SHELLO_CMDS.tmp"; mv "$SHELLO_CMDS.tmp" "$SHELLO_CMDS"
  print -r -- "${name}	${cmd}" >> "$SHELLO_CMDS"
  print "$(_e 💾)$(_t saved_ok): \e[1m$name\e[0m → $cmd"
}
_shello_saved() {
  [[ -s $SHELLO_CMDS ]] || { print "$(_e 📋)$(_t saved_empty)"; return; }
  print -P "\n%B$(_e 📋)$(_t saved_title)%b"
  local n c; while IFS=$'\t' read -r n c; do printf "  \e[36m%-14s\e[0m %s\n" "$n" "$c"; done < "$SHELLO_CMDS"
  print
}
_shello_get() { awk -F'\t' -v n="$1" '$1==n{sub(/^[^\t]*\t/,""); print; exit}' "$SHELLO_CMDS"; }
_shello_run() {
  local cmd; cmd=$(_shello_get "$1")
  [[ -z $cmd ]] && { print "❌ $(_t no_such): $1"; _shello_saved; return 1; }
  print "$(_e ▶️)\e[1;36m$cmd\e[0m"; print -s -- "$cmd"; eval "$cmd"
}
_shello_unsave() {
  [[ -z $(_shello_get "$1") ]] && { print "❌ $(_t no_such): $1"; return 1; }
  grep -v "^${1}	" "$SHELLO_CMDS" > "$SHELLO_CMDS.tmp"; mv "$SHELLO_CMDS.tmp" "$SHELLO_CMDS"
  print "$(_e 🗑️)$(_t deleted): $1"
}
_shello_complete_saved() { compadd -- ${(f)"$(cut -f1 "$SHELLO_CMDS")"}; }

# ── SLM 연결 ──────────────────────────────────────────────
_shello_ensure_ollama() {
  curl -s -m 1 http://localhost:11434/api/tags >/dev/null 2>&1 && return 0
  (( $+commands[ollama] )) || { print "❌ $(_t no_ollama)"; return 1; }
  print "$(_e 🦙)$(_t starting)"
  (ollama serve >/dev/null 2>&1 &)
  local i; for i in {1..20}; do
    curl -s -m 1 http://localhost:11434/api/tags >/dev/null 2>&1 && return 0; sleep 0.5
  done
  print "❌ $(_t ollama_fail)"; return 1
}
_shello_sys() {
  local -A L=(ko "Korean (한국어)" en "English" zh "Simplified Chinese (简体中文)")
  local s="You are Shello, a macOS zsh terminal assistant for a beginner. Always answer in ${L[$SHELLO_AI_LANG]}. Be short. Wrap commands in \`backticks\`. Put ⚠️ before dangerous commands (rm -rf, sudo...)."
  [[ $SHELLO_EMOJI == on ]] && s+=" Use a few helpful emoji." || s+=" Do not use emoji."
  print -r -- "$s"
}
# _shello_ask 시스템지시 질문 [대화기록파일]
_shello_ask() {
  _shello_ensure_ollama || return 1
  python3 -I - "$SHELLO_API" "$SHELLO_MODEL" "$1" "$2" "${3:-}" <<'PY'
import sys, json, urllib.request, os
api, model, system, prompt, hist = sys.argv[1:6]
ctx = ""
if hist and os.path.exists(hist):
    ctx = open(hist, encoding="utf-8").read()[-4000:]
full = (f"Previous conversation:\n{ctx}\n\nUser: {prompt}") if ctx else prompt
body = json.dumps({"model": model, "system": system, "prompt": full,
                   "stream": True, "options": {"temperature": 0.2}}).encode()
req = urllib.request.Request(api, body, {"Content-Type": "application/json"})
out = []
try:
    with urllib.request.urlopen(req, timeout=180) as r:
        for line in r:
            d = json.loads(line); t = d.get("response", "")
            out.append(t); print(t, end="", flush=True)
            if d.get("done"): break
    print()
    if hist:
        with open(hist, "a", encoding="utf-8") as f:
            f.write(f"User: {prompt}\nAssistant: {''.join(out)}\n")
except Exception as e:
    print(f"❌ AI: {e}  (model: {model} — check `ollama list`)")
PY
}

'?'() {
  [[ -z "$*" ]] && { print "$(_t usage): $(_t u_ask)"; return; }
  print "$(_e 🤖)\e[2m($SHELLO_MODEL $(_t thinking))\e[0m"
  _shello_ask "$(_shello_sys)" "$*"
}
alias '?'='noglob ?'

why() {
  [[ -z $_SHELLO_LAST_CMD ]] && return
  print "$(_e 🔍)\e[1m$_SHELLO_LAST_CMD\e[0m  \e[2m(Ctrl+C = stop)\e[0m"; sleep 2
  local out; out=$(eval "$_SHELLO_LAST_CMD" 2>&1 | tail -30)
  _shello_ask "$(_shello_sys)" "This command failed: $_SHELLO_LAST_CMD
Output:
$out
Explain why and how to fix it."
}

howto() {
  [[ -z "$*" ]] && { print "$(_t usage): $(_t u_howto)"; return; }
  local cmd
  cmd=$(_shello_ask "Output exactly one macOS zsh command line. No explanation, no quotes, no code fences." "$*" \
        | sed -e 's/^```[a-z]*//' -e 's/```$//' -e '/^$/d' | head -1)
  [[ -z $cmd || $cmd == ❌* ]] && { print "$cmd"; return 1; }
  print "\n  $(_e 💡)$(_t suggest): \e[1;36m$cmd\e[0m"
  read -q "?  $(_t run_q)" || { print "\n  $(_t canceled)"; return; }
  print; print -s -- "$cmd"; eval "$cmd"
}

# ── AI 전용 모드 ───────────────────────────────────────────
typeset -g SHELLO_AI_MODE=0 SHELLO_AI_HIST=""
_shello_ai_toggle() {
  if (( SHELLO_AI_MODE )); then
    SHELLO_AI_MODE=0; [[ -n $SHELLO_AI_HIST ]] && rm -f "$SHELLO_AI_HIST"; SHELLO_AI_HIST=""
    print "$(_e 💻)$(_t ai_off)"
  else
    SHELLO_AI_MODE=1; SHELLO_AI_HIST=$(mktemp -t shello-ai)
    print -P "%F{magenta}$(_e 🤖)$(_t ai_on)%f"
  fi
}
_shello_chat() {
  print "$(_e 🤖)\e[2m($SHELLO_MODEL)\e[0m"
  _shello_ask "$(_shello_sys)" "$*" "$SHELLO_AI_HIST"
}
# Enter 키: AI 모드면 입력을 AI에게 보냄 ( /명령 과 $ 명령 은 그대로 실행 )
_shello_accept_line() {
  if (( SHELLO_AI_MODE )) && [[ -n ${BUFFER// } ]]; then
    if [[ $BUFFER == '$'* ]]; then
      BUFFER=${BUFFER:1}                       # $명령 → 셸에서 실행
    elif [[ $BUFFER != /* ]]; then
      BUFFER="_shello_chat ${(qq)BUFFER}"      # 나머지 → AI에게
    fi
  fi
  zle accept-line
}
zle -N _shello_accept_line
bindkey '^M' _shello_accept_line
# AI 모드일 때 입력줄 오른쪽에 표시
_shello_line_init() {
  if (( SHELLO_AI_MODE )); then
    POSTDISPLAY="   [🤖 AI]"; region_highlight+=("P0 ${#POSTDISPLAY} fg=magenta,bold")
  else POSTDISPLAY=""; fi
}
zle -N zle-line-init _shello_line_init

# ── 슬래시 명령 ────────────────────────────────────────────
_shello_slash() {
  local sub=$1; shift
  case $sub in
    help|"")   _shello_help ;;
    tools)     _shello_tools ;;
    settings|config) _shello_settings ;;
    save)      _shello_save "$@" ;;
    saved|list) _shello_saved ;;
    run)       _shello_run "$@" ;;
    unsave|rm) _shello_unsave "$@" ;;
    ai)        _shello_ai_toggle ;;
    *)         print "❓ /$sub"; _shello_help ;;
  esac
}
for _c in help tools settings config save saved list run unsave ai; do
  alias "/$_c"="noglob _shello_slash $_c"
done; unset _c
compdef _shello_complete_saved _shello_slash 2>/dev/null

# ── 훅: 실패 안내 ─────────────────────────────────────────
_shello_preexec() { [[ $1 == _shello_chat* ]] || _SHELLO_LAST_CMD="$1"; }
_shello_precmd()  {
  local s=$?; _SHELLO_LAST_STATUS=$s
  if [[ $SHELLO_FAIL_HINT == on ]] && (( s != 0 && s != 130 && ! SHELLO_AI_MODE )) \
     && [[ -n $_SHELLO_LAST_CMD && $_SHELLO_LAST_CMD != why* ]]; then
    print -P "%F{208}$(_e ⚠️)$(_t failed) ($s) — $(_t type_why)%f"
  fi
}
autoload -Uz add-zsh-hook
add-zsh-hook preexec _shello_preexec
add-zsh-hook precmd  _shello_precmd

command_not_found_handler() {
  print -P "%F{red}$(_e ❓)'$1' $(_t not_found)%f  $(_e 🤖)%B? $1%b $(_t ask_ai)" >&2
  return 127
}

# ── / 메뉴: 빈 줄에서 / 를 누르면 화살표로 고르는 목록 ──────
_shello_menu_items() {
  reply=(
    "/tools|$(_t m_tools)"   "/settings|$(_t m_settings)"
    "/save |$(_t m_save)"    "/saved|$(_t m_saved)"
    "/run |$(_t m_run)"      "/unsave |$(_t m_unsave)"
    "/ai|$(_t m_ai)"         "/help|$(_t m_help)")
  # 저장한 명령도 메뉴에 바로 표시
  local n c; while IFS=$'\t' read -r n c; do reply+=("/run $n|💾 $c"); done < "$SHELLO_CMDS"
}
_shello_slash_key() {
  if [[ -n $BUFFER ]]; then LBUFFER+="/"; return; fi
  local -a reply items; _shello_menu_items; items=("${reply[@]}")
  local sel=1 key k2 k3 i msg filter="" ; local -a shown
  while true; do
    shown=()
    for i in $items; do [[ -z $filter || ${i%%|*} == /${filter}* ]] && shown+=("$i"); done
    (( sel > $#shown )) && sel=$#shown; (( sel < 1 )) && sel=1
    BUFFER="/$filter"; CURSOR=$#BUFFER
    msg="$(_t menu_hint)"
    for (( i=1; i<=$#shown; i++ )); do
      if (( i == sel )); then msg+=$'\n'"  ▶ ${(r:14:)${shown[i]%%|*}} ${shown[i]#*|}"
      else msg+=$'\n'"    ${(r:14:)${shown[i]%%|*}} ${shown[i]#*|}"; fi
    done
    (( $#shown )) || msg+=$'\n'"    $(_t none)"
    zle -M "$msg"; zle -R
    read -k key
    case $key in
      $'\e') read -t 0.05 -k k2; read -t 0.05 -k k3
             case "$k2$k3" in
               '[A'|'OA') (( sel > 1 )) && (( sel-- )) || sel=$#shown ;;
               '[B'|'OB') (( sel < $#shown )) && (( sel++ )) || sel=1 ;;
               *) BUFFER=""; zle -M ""; return ;;
             esac ;;
      $'\r'|$'\n')
             (( $#shown )) || { BUFFER=""; zle -M ""; return; }
             BUFFER=${shown[sel]%%|*}; CURSOR=$#BUFFER; zle -M ""
             [[ $BUFFER == *" " ]] && return     # 이름을 더 입력해야 하는 명령
             zle _shello_accept_line; return ;;
      $'\t') (( sel < $#shown )) && (( sel++ )) || sel=1 ;;
      $'\x7f'|$'\b')
             [[ -z $filter ]] && { BUFFER=""; zle -M ""; return; }
             filter=${filter[1,-2]} ;;
      $'\x03') BUFFER=""; zle -M ""; return ;;
      *) filter+=$key; sel=1 ;;
    esac
  done
}
zle -N _shello_slash_key
bindkey '/' _shello_slash_key
# /run, /unsave 뒤에서 Tab → 저장한 이름 고르기
_shello_slash_args() { [[ $words[1] == /(run|unsave) ]] && _shello_complete_saved; }
compdef _shello_slash_args -P '/*' 2>/dev/null

[[ $SHELLO_WELCOME == on ]] && print -P "%F{244}$(_e 👋)%B$(date '+%m/%d %H:%M')%b  ·  $(_t hello)%f"
