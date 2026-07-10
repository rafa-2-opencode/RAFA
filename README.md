# OpenCode Methodology Suite

[English](README.md) · [中文](README.zh-CN.md)

Local workspace that holds the publishable repos for the **OpenCode Methodology Suite**. The public entry point is always [opencode-methodology](https://github.com/openrafa/opencode-methodology).

> **Install from scratch:** follow [install-from-scratch](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.md) to populate `~/.config/opencode/` and `~/.opencode/` on a clean machine.

## Repos in this workspace

```text
opencode-methodology/     # hub docs — start here
opencode-command-kit/     # → ~/.config/opencode/{commands,agents}
opencode-skill-runtime/   # → ~/.config/opencode/.scripts/venv-manager.sh
opencode-wiki-skills/     # → ~/.opencode/skills/  (remote: opencode-obsidian-wiki)
opencode-writing-skills/  # → ~/.opencode/skills/opencode-writing/
```

| Local folder | GitHub remote | Role |
| --- | --- | --- |
| `opencode-methodology/` | [openrafa/opencode-methodology](https://github.com/openrafa/opencode-methodology) | Hub + install from scratch |
| `opencode-command-kit/` | [openrafa/opencode-command-kit](https://github.com/openrafa/opencode-command-kit) | Commands, **adapted from** [opencode-power-pack](https://github.com/waybarrios/opencode-power-pack) |
| `opencode-skill-runtime/` | [openrafa/opencode-skill-runtime](https://github.com/openrafa/opencode-skill-runtime) | Python isolation |
| `opencode-wiki-skills/` | [openrafa/opencode-obsidian-wiki](https://github.com/openrafa/opencode-obsidian-wiki) | Wiki skills, **fork of** [AgriciDaniel/claude-obsidian](https://github.com/AgriciDaniel/claude-obsidian); **borrows ideas from** [Karpathy llm-wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) + [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) |
| `opencode-writing-skills/` | [openrafa/opencode-writing-skills](https://github.com/openrafa/opencode-writing-skills) | Writing skills, **vendored from** [blader/humanizer](https://github.com/blader/humanizer) + [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh) |

Orchestration dependency (install upstream, not vendored here): [code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent).

## Getting started

1. Open [opencode-methodology README](https://github.com/openrafa/opencode-methodology#readme).
2. Run the install guide (EN / [中文](https://github.com/openrafa/opencode-methodology/blob/main/docs/install-from-scratch.zh-CN.md)).
3. Keep live credentials and vault paths in your private OpenCode config only.

Each subfolder has bilingual READMEs (`README.md` ↔ `README.zh-CN.md`).

## License & credit

MIT License — Copyright (c) 2026 [Cyame](https://github.com/Cyame). See [`LICENSE`](LICENSE).
