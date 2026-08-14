#!/bin/sh
# rulesmith 安装：把适配器写入 ~/.claude/skills 与 ~/.codex/prompts，{{ROOT}} 替换为本仓库绝对路径
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$HOME/.claude/skills/rulesmith" "$HOME/.codex/prompts"
sed "s|{{ROOT}}|$ROOT|g" "$ROOT/adapters/claude/skills/rulesmith/SKILL.md" > "$HOME/.claude/skills/rulesmith/SKILL.md"
sed "s|{{ROOT}}|$ROOT|g" "$ROOT/adapters/codex/prompts/rulesmith.md"   > "$HOME/.codex/prompts/rulesmith.md"

echo "done."
echo "  Claude Code: /rulesmith audit|compress|route [文件]"
echo "  Codex:       /prompts:rulesmith audit|compress|route [文件]"
