# rulesmith

中文 | **[English](README.md)**

优化 agent 规则文件（CLAUDE.md / AGENTS.md），同时适配 **Claude Code** 与 **OpenAI Codex**——审计 token 浪费、压缩冗长规则、把可强制的规则彻底迁出提示词。

## 理念

自然语言规则只会越写越多，而每一行在**每次**会话里都消耗 token——何况大多数规则根本不该待在提示词里：

| 类别 | 最优载体 | 上下文成本 | 执行率 |
|------|----------|-----------|--------|
| 机器可强制（"提交前跑测试"） | hook / linter / CI | 0 token | 100% |
| 每次会话必需（角色、输出语言） | 常驻主文件，压缩到最短 | 小 | 高 |
| 其余（流程细节、低频场景） | 按需文件 + 一行索引 | 用到才付 | 用到才需要 |

rulesmith 不是确定性 CLI——判断自然语言规则需要模型。核心是一套与平台无关的方法论提示词（`core/`），两端各一个瘦适配器。

## 真实项目效果

一个生产级 Umi 4 + React 项目的 130 行 `AGENTS.md`，跑完 `/rulesmith route` 后：

| | 常驻 token | 强制方式 |
|---|---|---|
| 之前 | ~3.5k | 全靠模型自觉 |
| 之后 | **~0.9k（-74%）** | 2 条规则硬强制（ESLint + PreToolUse hook），4 个按需文件 |

规则不变、语义不变——上下文成本降到四分之一，可强制的部分真正被强制。

## 安装

**Claude Code** —— 通过插件市场一键安装：

```text
/plugin marketplace add seesawz/rulesmith
/plugin install rulesmith@rulesmith
```

**Codex** —— 无插件系统，拷贝 prompt 安装（仓库路径自动写入）：

```sh
git clone https://github.com/seesawz/rulesmith && cd rulesmith
./install.sh
```

## 使用

```text
Claude Code:  /rulesmith audit|compress|route [文件]
Codex:        /prompts:rulesmith audit|compress|route [文件]
```

文件缺省时自动检测当前目录的 `./CLAUDE.md` 或 `./AGENTS.md`。

## 三个模式

**audit** —— 只读分析。逐条分类、查重、查冲突、估算 token 成本：

```
| # | 规则摘要        | 行号  | 类别      | 问题       | 预估节省 |
|---|----------------|-------|-----------|-----------|----------|
| 1 | 提交前跑测试    | 12    | hook      | 可强制     | ~40      |
| 2 | 部署检查清单    | 30-80 | 按需      | 低频使用   | ~600     |
```

**compress** —— 按压缩规范重写（祈使句、一条一行、示例胜过描述），保持语义不变。先展示结果，确认后才写回。

**route** —— 完整迁移：生成 hook 配置草稿（Claude Code 用 `settings.json`；Codex 无 hooks 机制，降级为 linter/CI 建议）、把低频规则拆进 `rules/*.md` 并留索引行、从单一事实源生成同步的 `CLAUDE.md` + `AGENTS.md` 双端文件。

## 目录结构

```
.claude-plugin/       # 插件 + 市场清单（Claude Code）
skills/rulesmith/     # Claude Code skill 适配器（相对引用 ../../core）
codex/prompts/        # Codex prompt 适配器（由 install.sh 安装）
core/methodology.md   # 共享大脑：分类决策树 + 压缩规范
core/modes/           # 各模式执行流程（audit / compress / route）
install.sh            # Codex 端安装脚本
```

## 明确不做

精确 token 计数（数量级估算够用）、插件市场打包、私有规则 DSL。需要时再加。
