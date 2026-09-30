# RAFA — 多工具 Agent 方案

[English](README.md) · [中文](README.zh-CN.md)

本地工作区，存放 **RAFA agent 方案**的发布仓库：多工具方案（opencode 插件 profiles、pi、omp、oh-my-openagents）+ common skill 包 + 按需 wiki profile。公开入口是 [opencode-methodology](https://github.com/openrafa/opencode-methodology)。

> **快速开始：** 一条命令从 openrafa 仓库初始化整套方案：

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/openrafa/RAFA/main/get-started.sh)
```

想先看脚本再跑也行：[`get-started.sh`](get-started.sh)。参数：`--dry-run`、`--skip-omo`、`--shared-wiki`、`--target DIR`。

## 方案结构

```text
~/.agents/
├── profiles.yaml            # agentctl — 不含密钥
├── skills/                  # common 包
│   └── humanizer / humanizer-zh
└── profiles/wiki/skills/    # wiki-*（按需：agentctl --profile wiki）
~/.config/opencode/
├── commands/  agents/       #   slash commands + persona（command kit）
├── .scripts/venv-manager.sh #   按 skill 的 Python 隔离（skill runtime）
└── opencode*.json           #   你的插件 profiles：clean / omo / super / vanilla
```

工具：**opencode**（主编码运行时，profile 驱动）、**pi**（轻量 agent）、**omp**（带 memory 的 harness，用于笔记/wiki/知识工作）、**oh-my-openagents**（编排 + 模型路由）。场景映射见 [tool-layering.md](https://github.com/openrafa/opencode-methodology/blob/main/docs/tool-layering.zh-CN.md)。

## 工作区仓库

| 本地目录 | GitHub Remote | 角色 | 安装位置 |
| --- | --- | --- | --- |
| `opencode-methodology/` | [openrafa/opencode-methodology](https://github.com/openrafa/opencode-methodology) | 主文档 + `agentctl` | `~/.local/bin/agentctl`、`~/.agents/profiles.yaml` |
| `opencode-command-kit/` | [openrafa/opencode-command-kit](https://github.com/openrafa/opencode-command-kit) | Commands + `/get-started`，**改编自** [opencode-power-pack](https://github.com/waybarrios/opencode-power-pack) | `~/.config/opencode/` |
| `opencode-skill-runtime/` | [openrafa/opencode-skill-runtime](https://github.com/openrafa/opencode-skill-runtime) | Python 隔离 | `~/.config/opencode/.scripts/` |
| `opencode-wiki-skills/` | [openrafa/opencode-obsidian-wiki](https://github.com/openrafa/opencode-obsidian-wiki) | Wiki skills，**fork 自** [AgriciDaniel/claude-obsidian](https://github.com/AgriciDaniel/claude-obsidian)；借用 [Karpathy llm-wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) + [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) 思路 | `~/.agents/profiles/wiki/skills/` |
| `opencode-writing-skills/` | [openrafa/opencode-writing-skills](https://github.com/openrafa/opencode-writing-skills) | 写作 skills，**vendored from** [blader/humanizer](https://github.com/blader/humanizer) + [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh) | `~/.agents/skills/` |

编排依赖（装上游，不在本工作区 vendored）：[code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)。

## 快速开始

1. 跑上面的一行命令（或走[从零安装](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.zh-CN.md)）。
2. 只装 skills 的替代方案 — 通过 skills CLI 把任一 skill 包安装到 74+ agent 运行时：

```bash
npx skills add openrafa/opencode-writing-skills          # humanizer 包
npx skills add openrafa/opencode-obsidian-wiki --skill wiki --skill wiki-ingest   # wiki skills 按需挑选
```

3. 读[工具分层](https://github.com/openrafa/opencode-methodology/blob/main/docs/tool-layering.zh-CN.md)，把工具映射到场景。
4. Live 凭证、provider 路由、vault 路径只留在你的私有配置里。

每个子目录都有双语 README（`README.md` ↔ `README.zh-CN.md`）。

## 许可与致谢

MIT License — Copyright (c) 2026 [Cyame](https://github.com/Cyame)。见 [`LICENSE`](LICENSE)。
