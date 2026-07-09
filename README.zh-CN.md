# OpenCode Methodology Suite（工作区）

[English](README.md) · [中文](README.zh-CN.md)

本目录是 **OpenCode Methodology Suite** 可发布仓库的本地工作区。对外的 **主入口**
始终是 [opencode-methodology](https://github.com/openrafa/opencode-methodology)。

> **从零安装：** 跟随
> [从零安装指南](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.zh-CN.md)，
> 在干净机器上得到 `~/.config/opencode/` 与 `~/.opencode/`。

## 本工作区中的仓库

```text
opencode-methodology/     # 主文档 — 从这里开始
opencode-command-kit/     # → ~/.config/opencode/{commands,agents}
opencode-skill-runtime/   # → ~/.config/opencode/.scripts/venv-manager.sh
opencode-wiki-skills/     # → ~/.opencode/skills/  （远程名：opencode-obsidian-wiki）
```

| 本地目录 | GitHub 远程 | 角色 |
| --- | --- | --- |
| `opencode-methodology/` | [openrafa/opencode-methodology](https://github.com/openrafa/opencode-methodology) | 入口 + 从零安装 |
| `opencode-command-kit/` | [openrafa/opencode-command-kit](https://github.com/openrafa/opencode-command-kit) | 命令（**改编自** [opencode-power-pack](https://github.com/waybarrios/opencode-power-pack)） |
| `opencode-skill-runtime/` | [openrafa/opencode-skill-runtime](https://github.com/openrafa/opencode-skill-runtime) | Python 隔离（**原创**） |
| `opencode-wiki-skills/` | [openrafa/opencode-obsidian-wiki](https://github.com/openrafa/opencode-obsidian-wiki) | Wiki skills（**fork 自** [AgriciDaniel/claude-obsidian](https://github.com/AgriciDaniel/claude-obsidian)；**借用思路自** [Karpathy llm-wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) + [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills)） |

编排依赖（装上游，不在此 vendoring）：
[code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)。

## 快速开始

1. 打开 [opencode-methodology README（中文）](https://github.com/openrafa/opencode-methodology/blob/main/README.zh-CN.md)。
2. 按从零安装指南操作（[English](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.md)）。
3. 真实凭证与 vault 路径只放在你自己的私有 OpenCode 配置里。

各子目录均有中英 README（`README.md` ↔ `README.zh-CN.md`）。

## 许可与署名

MIT License — Copyright (c) 2026 [Cyame](https://github.com/Cyame)。
见 [`LICENSE`](LICENSE)。
