# route：分类落地 + 双端同步

输入：规则文件路径（视为单一事实源）。

## 产出三样

1. **hook 草稿**
   - Claude Code → `settings.json` hooks 片段（可直接合并）
   - Codex → 无 hooks 机制，降级为 linter / CI 建议，报告中明确标注"Codex 端无法强制"
2. **按需文件**：低频规则拆到 `rules/*.md`，主文件原位替换为一行索引
3. **双端生成**
   - `CLAUDE.md`：`@rules/core.md` 导入 + Claude 专属段
   - `AGENTS.md`：内联全文（Codex 不支持 @ 导入），或询问用户改用软链

## 约束

先展示全部产出计划（写哪些文件、各放什么），用户确认后才写盘。
