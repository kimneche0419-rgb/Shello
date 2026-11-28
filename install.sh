#!/usr/bin/env zsh
# Shello 설치 스크립트 — Copyright (c) 2026 kimneche0419-rgb. MIT License.
set -e
RAW="https://raw.githubusercontent.com/kimneche0419-rgb/Shello/main/shello.zsh"
SRC="${0:A:h}/shello.zsh"
DEST="$HOME/.shello.zsh"
ZSHRC="$HOME/.zshrc"
LINE='[[ -t 0 && -t 1 && -f ~/.shello.zsh ]] && source ~/.shello.zsh'

if [[ -f $SRC ]]; then
  cp "$SRC" "$DEST"                                  # 저장소 폴더에서 실행
else
  print "⬇️  GitHub에서 shello.zsh 받는 중..."        # curl 한 줄 설치
  TMP=$(mktemp)
  curl -fsSL "$RAW" -o "$TMP" || { print "❌ 다운로드 실패: $RAW"; exit 1; }
  zsh -n "$TMP" || { print "❌ 받은 파일이 올바르지 않습니다"; rm -f "$TMP"; exit 1; }
  mv "$TMP" "$DEST"
fi
print "✅ $DEST 설치"

if ! grep -qF '.shello.zsh' "$ZSHRC" 2>/dev/null; then
  [[ -f $ZSHRC ]] && cp "$ZSHRC" "$ZSHRC.bak-shello-$(date +%Y%m%d%H%M%S)"
  printf '\n# Shello — 터미널 도우미 (https://github.com/kimneche0419-rgb/Shello)\n%s\n' "$LINE" >> "$ZSHRC"
  print "✅ ~/.zshrc 에 연결 (기존 파일은 .bak-shello-* 로 백업)"
else
  print "ℹ️  ~/.zshrc 에 이미 연결되어 있음"
fi

# 준비사항 점검
print "\n🔎 준비사항 점검"
(( $+commands[python3] )) && print "  ✅ python3" || print "  ❌ python3 — AI 기능에 필요 (https://www.python.org)"
(( $+commands[curl] ))    && print "  ✅ curl"    || print "  ❌ curl"
if (( $+commands[ollama] )); then
  print "  ✅ ollama"
  ollama list 2>/dev/null | grep -q 'qwen2.5-coder:3b' \
    && print "  ✅ 기본 모델 qwen2.5-coder:3b" \
    || print "  ⚠️  기본 모델 없음 → ollama pull qwen2.5-coder:3b"
else
  print "  ⚠️  ollama 없음 — AI 기능(?, why, howto, /ai)에 필요 (https://ollama.com)"
fi

print "\n🎉 완료! 새 터미널을 열거나  exec zsh  를 입력하세요."
