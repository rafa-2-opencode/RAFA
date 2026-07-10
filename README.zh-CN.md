# OpenCode Methodology Suite

[English](README.md) · [中文](README.zh-CN.md)

**OpenCode Methodology Suite** 的本地工作区。对外主入口是 [opencode-methodology](https://github.com/openrafa/opencode-methodology)。

> **从零安装：** 按[安装指南](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.zh-CN.md)在干净机器上部署 `~/.config/opencode/` 与 `~/.opencode/`。

## 仓库

```text
opencode-methodology/     # 主文档，从这里开始
opencode-command-kit/     # → ~/.config/opencode/{commands,agents}
opencode-skill-runtime/   # → ~/.config/opencode/.scripts/venv-manager.sh
opencode-wiki-skills/     # → ~/.opencode/skills/，远程名 opencode-obsidian-wiki
opencode-writing-skills/  # → ~/.opencode/skills/opencode-writing/
```

| 本地目录 | GitHub 远程 | 角色 |
| --- | --- | --- |
| `opencode-methodology/` | [openrafa/opencode-methodology](https://github.com/openrafa/opencode-methodology) | 入口 + 从零安装 |
| `opencode-command-kit/` | [openrafa/opencode-command-kit](https://github.com/openrafa/opencode-command-kit) | 命令，**改编自** [opencode-power-pack](https://github.com/waybarrios/opencode-power-pack) |
| `opencode-skill-runtime/` | [openrafa/opencode-skill-runtime](https://github.com/openrafa/opencode-skill-runtime) | Python 隔离 |
| `opencode-wiki-skills/` | [openrafa/opencode-obsidian-wiki](https://github.com/openrafa/opencode-obsidian-wiki) | Wiki skills，**fork 自** [AgriciDaniel/claude-obsidian](https://github.com/AgriciDaniel/claude-obsidian)；**借用思路自** [Karpathy llm-wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) + [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) |
| `opencode-writing-skills/` | [openrafa/opencode-writing-skills](https://github.com/openrafa/opencode-writing-skills) | 写作 skills，**vendored from** [blader/humanizer](https://github.com/blader/humanizer) + [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh) |

编排依赖：[code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)，装上游而非本地副本。

## 快速开始

1. 打开 [opencode-methodology 中文 README](https://github.com/openrafa/opencode-methodology/blob/main/README.zh-CN.md)。
2. 按从零安装指南操作（[English](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.md)）。
3. 真实凭证与 vault 路径只放在私有 OpenCode 配置里。

各子目录均有中英 README：`README.md` ↔ `README.zh-CN.md`。

## 许可

MIT License — Copyright (c) 2026 [Cyame](https://github.com/Cyame)。见 [`LICENSE`](LICENSE)。
