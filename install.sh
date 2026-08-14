#!/bin/sh
# Codex 端安装（Claude Code 请用插件市场，见 README）
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$HOME/.codex/prompts"
sed "s|{{ROOT}}|$ROOT|g" "$ROOT/codex/prompts/rulesmith.md" > "$HOME/.codex/prompts/rulesmith.md"

echo "done: Codex 中使用 /prompts:rulesmith audit|compress|route [文件]"
