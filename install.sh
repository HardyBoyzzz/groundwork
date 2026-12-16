#!/usr/bin/env bash
# Groundwork installer — Claude Code (macOS/Linux)
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills"
AGENTS_DEST="$HOME/.claude/agents"

mkdir -p "$DEST" "$AGENTS_DEST"
cp -R "$SRC/skills/." "$DEST/"
cp -R "$SRC/agents/." "$AGENTS_DEST/"

echo "Installed Groundwork skills to $DEST"
echo "Installed Groundwork subagents to $AGENTS_DEST"
echo "Start Claude Code and try: /groundwork or /shape"
