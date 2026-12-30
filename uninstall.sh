#!/bin/bash
# zukai スキルを外す。消さずに ~/.claude/backups/ へ退避する。
# 使い方: bash uninstall.sh [スキルの置き場]
set -euo pipefail

DEST_ROOT="${1:-${HOME}/.claude/skills}"
DEST="${DEST_ROOT}/zukai"

if [ ! -e "${DEST}" ]; then
  echo "入っていません：${DEST}"
  exit 0
fi

BK="${HOME}/.claude/backups/zukai-uninstall-$(date '+%Y%m%d-%H%M%S')"
mkdir -p "${BK}"
mv "${DEST}" "${BK}/"
echo "外しました。退避した先：${BK}/zukai"
