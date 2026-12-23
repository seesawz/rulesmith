[![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](https://github.com/the-shop/mitnc/blob/main/LICENSE)

# rulesmith

**[中文](README.zh-CN.md)** | English

Optimize agent rules files (CLAUDE.md / AGENTS.md) for **Claude Code** and **OpenAI Codex** — audit token waste, compress bloated rules, and migrate enforceable rules out of the prompt entirely.

## Why

Natural-language rules files grow. Every line costs tokens in *every* session, and most rules don't belong in a prompt at all:

| Category | Best home | Context cost | Enforcement |
|----------|-----------|--------------|-------------|
| Machine-enforceable ("run tests before commit") | hook / linter / CI | 0 tokens | 100% |
| Needed every session (role, output language) | main rules file, compressed | small | high |
| Everything else (workflows, rare cases) | on-demand file + one-line index | paid only when used | only when needed |

rulesmith is not a deterministic CLI — judging natural-language rules requires a model. The core is a platform-agnostic methodology prompt pack (`core/`), with a thin adapter for each platform.

## Result on a real project

A 130-line `AGENTS.md` on a production Umi 4 + React codebase, after `/rulesmith route`:

| | Resident tokens | Enforcement |
|---|---|---|
| Before | ~3.5k | model's good behavior only |
| After | **~0.9k (−74%)** | 2 rules hard-enforced (ESLint + PreToolUse hook), 4 on-demand files |

Same rules, same semantics — a quarter of the context cost, with the enforceable parts actually enforced.

## Install

**Claude Code** — install as a plugin from the marketplace:

```text
/plugin marketplace add seesawz/rulesmith
/plugin install rulesmith@rulesmith
```

**Codex** — no plugin system, so copy the prompt (repo path baked in):

```sh
git clone https://github.com/seesawz/rulesmith && cd rulesmith
./install.sh
```

## Usage

```text
Claude Code:  /rulesmith audit|compress|route [file]
Codex:        /prompts:rulesmith audit|compress|route [file]
```

File defaults to `./CLAUDE.md` or `./AGENTS.md` (auto-detected).

## Modes

**audit** — read-only analysis. Classifies every rule, detects duplicates/conflicts, estimates token cost:

```
| # | Rule (summary)        | Line | Category | Issue            | Est. savings |
|---|-----------------------|------|----------|------------------|--------------|
| 1 | Run tests pre-commit  | 12   | hook     | enforceable      | ~40          |
| 2 | Deploy checklist      | 30-80| on-demand| rarely needed    | ~600         |
```

**compress** — rewrites in the compressed style (imperative, one rule per line, examples over prose), preserving semantics. Shows the result and waits for confirmation before writing.

**route** — full migration: generates hook config drafts (Claude Code `settings.json`; linter/CI suggestions for Codex, which has no hooks), splits low-frequency rules into `rules/*.md` with index lines, and produces a synced `CLAUDE.md` + `AGENTS.md` pair from a single source of truth.

## Layout

```
.claude-plugin/       # plugin + marketplace manifests (Claude Code)
skills/rulesmith/     # Claude Code skill shim (references ../../core)
codex/prompts/        # Codex prompt shim (installed by install.sh)
core/methodology.md   # the shared brain: classification tree + compression spec
core/modes/           # per-mode procedures (audit / compress / route)
install.sh            # Codex-side installer
```

## Deliberately not included

Exact token counting (order-of-magnitude estimates are enough), plugin-marketplace packaging, a custom rules DSL. Add when needed.
