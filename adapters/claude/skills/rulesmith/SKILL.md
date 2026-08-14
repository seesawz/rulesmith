---
name: rulesmith
description: 优化 agent 规则文件（CLAUDE.md / AGENTS.md）——审计 token 浪费、压缩冗长规则、把可强制的规则迁移到 hooks。用法 /rulesmith audit|compress|route [文件]。当用户想精简、整理、审计 CLAUDE.md、AGENTS.md 或任何 agent 规则文件时使用。
---

# rulesmith

1. 先读方法论：`{{ROOT}}/core/methodology.md`
2. 解析 `$ARGUMENTS`：
   - 第一个词 = 模式：`audit` | `compress` | `route`（缺省 `audit`）
   - 第二个词 = 目标文件（缺省：优先 `./CLAUDE.md`，其次 `./AGENTS.md`）
3. 读 `{{ROOT}}/core/modes/<模式>.md` 并严格执行

模式未知时列出三种模式及用途，停止。
