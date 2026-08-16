#!/bin/bash
# 把全局 agent 规则（agents/AGENTS.md）分发到本机四个落点。
# 用法：./install.sh  （幂等，可重复执行）
# 适用：macOS / Linux / WSL2 / Windows Git Bash
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/agents/AGENTS.md"

mkdir -p "$HOME/.dsh"
mkdir -p "$HOME/.codex"
mkdir -p "$HOME/.config/opencode"
mkdir -p "$HOME/.claude"

install -m 644 "$SRC" "$HOME/.dsh/AGENTS.md"
install -m 644 "$SRC" "$HOME/.codex/AGENTS.md"
install -m 644 "$SRC" "$HOME/.config/opencode/AGENTS.md"
install -m 644 "$SRC" "$HOME/.claude/CLAUDE.md"

echo "Synced:"
echo "  $HOME/.dsh/AGENTS.md"
echo "  $HOME/.codex/AGENTS.md"
echo "  $HOME/.config/opencode/AGENTS.md"
echo "  $HOME/.claude/CLAUDE.md"
