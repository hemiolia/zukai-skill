#!/bin/bash
# zukai スキルを入れる。
# 使い方: bash install.sh [スキルの置き場]
#   置き場を省くと ~/.claude/skills に入れる。
#   すでに入っていれば、前の版を ~/.claude/backups/ に退避してから入れ替える（消さない）。
#   前の版に、自分の案件の値を書いた local/ が在れば、新しい版へ写して残す。
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="${HERE}/zukai"
DEST_ROOT="${1:-${HOME}/.claude/skills}"
DEST="${DEST_ROOT}/zukai"
BK=""

if [ ! -f "${SRC}/SKILL.md" ]; then
  echo "zukai/SKILL.md が見つかりません。展開したフォルダの中の install.sh を実行してください。" >&2
  exit 1
fi

mkdir -p "${DEST_ROOT}"
if [ -e "${DEST}" ]; then
  BK="${HOME}/.claude/backups/zukai-install-$(date '+%Y%m%d-%H%M%S')"
  mkdir -p "${BK}"
  mv "${DEST}" "${BK}/"
  echo "前の版を退避しました：${BK}/zukai"
fi

cp -R "${SRC}" "${DEST}"
if [ -n "${BK}" ] && [ -d "${BK}/zukai/local" ] && [ ! -e "${DEST}/local" ]; then
  cp -R "${BK}/zukai/local" "${DEST}/local"
  echo "local/ を引き継ぎました：${DEST}/local"
fi
echo "入れました：${DEST}"
echo "Claude Code を起動し直すと使えます。"
