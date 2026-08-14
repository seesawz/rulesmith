# rulesmith

优化 agent 规则文件（CLAUDE.md / AGENTS.md）的提示词工具包，同时适配 Claude Code 与 Codex。

## 理念

规则分三类，各有最优载体：

| 类别 | 载体 | 上下文成本 | 执行率 |
|------|------|-----------|--------|
| 机器可强制 | hook / linter / CI | 0 token | 100% |
| 每次会话必需 | 常驻主文件，压缩到最短 | 小 | 高 |
| 其余 | 按需文件，主文件留索引 | 用到才付 | 用到才需要 |

核心是一套与平台无关的方法论提示词（`core/`），两端各一个瘦适配器。
不是确定性 CLI——优化自然语言规则需要模型判断。

## 安装

```sh
./install.sh
```

## 使用

```text
Claude Code:  /rulesmith audit|compress|route [文件]
Codex:        /prompts:rulesmith audit|compress|route [文件]
```

文件缺省时自动检测当前目录的 CLAUDE.md / AGENTS.md。

## 三个模式

- **audit**：只读分析。逐条分类、查重、查冲突、token 成本估算
- **compress**：原地精简。保持语义重写，确认后写回
- **route**：分类落地。生成 hook 草稿、拆出按需文件、生成 CLAUDE.md 与 AGENTS.md 双端同步

## 未做（需要时再加）

精确 token 计数、插件市场打包、私有规则 DSL。
