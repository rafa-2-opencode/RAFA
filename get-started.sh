#!/usr/bin/env bash
# get-started.sh — one-shot bootstrap for the RAFA agent stack.
#
#   bash <(curl -fsSL https://raw.githubusercontent.com/openrafa/RAFA/main/get-started.sh)
#   bash get-started.sh --dry-run         # preview without writing
#   bash get-started.sh --skip-omo        # skip oh-my-openagent install
#   bash get-started.sh --shared-wiki     # install wiki skills into ~/.agents/skills (always-on)
#   bash get-started.sh --target DIR      # clone repos into DIR (default ~/src/openrafa)
#
# What it does:
#   1. clones / updates the five openrafa repos into $TARGET
#   2. command kit      -> ~/.config/opencode/{commands,agents}
#   3. writing skills   -> ~/.agents/skills/          (always-on / common pack)
#   4. wiki skills      -> ~/.agents/profiles/wiki/skills  (opt-in profile; see --shared-wiki)
#   5. skill runtime    -> ~/.config/opencode/.scripts/venv-manager.sh
#   6. agentctl         -> ~/.agents/profiles.yaml + ~/.local/bin/agentctl
#   7. OMOS (optional)  -> bunx oh-my-openagent install
#   8. prints a verification checklist
#
# Idempotent: safe to re-run; existing clones update in place, skill installs merge.
# Does not write provider keys, vault paths, or live MCP secrets.

set -euo pipefail

TARGET="${TARGET:-$HOME/src/openrafa}"
SKIP_OMO=0
DRY_RUN=0
SHARED_WIKI=0
OMOS_CMD="${OMOS_CMD:-bunx oh-my-openagent install}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:?missing value for --target}"
      shift 2
      ;;
    --skip-omo)
      SKIP_OMO=1
      shift
      ;;
    --shared-wiki)
      SHARED_WIKI=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      sed -n '2,20p' "${BASH_SOURCE[0]}"
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

log() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
ok()  { printf '\033[1;32m  ok\033[0m %s\n' "$*"; }

REPOS=(
  "opencode-methodology|https://github.com/openrafa/opencode-methodology.git"
  "opencode-command-kit|https://github.com/openrafa/opencode-command-kit.git"
  "opencode-skill-runtime|https://github.com/openrafa/opencode-skill-runtime.git"
  "opencode-obsidian-wiki|https://github.com/openrafa/opencode-obsidian-wiki.git"
  "opencode-writing-skills|https://github.com/openrafa/opencode-writing-skills.git"
)

# ─── 1. clones ───────────────────────────────────────────────────────────────
log "Cloning the five openrafa repos into $TARGET"
mkdir -p "$TARGET"
for entry in "${REPOS[@]}"; do
  name="${entry%%|*}"; url="${entry##*|}"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  would clone/update $name"
    continue
  fi
  if [[ -d "$TARGET/$name/.git" ]]; then
    git -C "$TARGET/$name" pull --ff-only --quiet || echo "  (pull failed for $name; continuing with local copy)"
    ok "$name updated"
  else
    git clone --quiet "$url" "$TARGET/$name"
    ok "$name cloned"
  fi
done

run_install() { # repo_dir script args...
  local dir="$1"; shift
  local script="$1"; shift
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  would run: bash $TARGET/$dir/$script $*"
  else
    bash "$TARGET/$dir/$script" "$@"
  fi
}

# ─── 2. command kit ──────────────────────────────────────────────────────────
log "Installing command kit -> ~/.config/opencode/"
run_install opencode-command-kit scripts/install.sh

# ─── 3. writing skills (common pack) ─────────────────────────────────────────
log "Installing writing skills -> ~/.agents/skills/ (common pack)"
run_install opencode-writing-skills scripts/install.sh

# ─── 4. wiki skills (profile by default) ─────────────────────────────────────
if [[ "$SHARED_WIKI" -eq 1 ]]; then
  log "Installing wiki skills -> ~/.agents/skills/ (--shared-wiki, always-on)"
  run_install opencode-obsidian-wiki scripts/install.sh
else
  log "Installing wiki skills -> ~/.agents/profiles/wiki/skills (opt-in profile)"
  run_install opencode-obsidian-wiki scripts/install.sh --profile wiki
fi

# ─── 5. skill runtime ────────────────────────────────────────────────────────
log "Installing skill runtime -> ~/.config/opencode/.scripts/venv-manager.sh"
if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "  would copy $TARGET/opencode-skill-runtime/bin/venv-manager.sh -> ~/.config/opencode/.scripts/"
else
  mkdir -p "$HOME/.config/opencode/.scripts"
  cp "$TARGET/opencode-skill-runtime/bin/venv-manager.sh" \
     "$HOME/.config/opencode/.scripts/venv-manager.sh"
fi
ok "venv-manager.sh in place"

# ─── 6. agentctl ─────────────────────────────────────────────────────────────
log "Installing agentctl (profile launcher) + ~/.agents/profiles.yaml"
AGENTCTL="$TARGET/opencode-methodology/bin/agentctl"
if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "  would run: python3 $AGENTCTL install --runtime-stubs"
else
  if ! command -v python3 >/dev/null 2>&1; then
    echo "  python3 not found — copy bin/agentctl onto PATH yourself (https://www.python.org/)"
  else
    python3 "$AGENTCTL" install --runtime-stubs || echo "  agentctl install failed; run it from opencode-methodology/bin/agentctl"
  fi
fi

# ─── 7. OMOS (optional) ──────────────────────────────────────────────────────
if [[ "$SKIP_OMO" -eq 0 ]]; then
  log "Installing OMOS / oh-my-openagent (skip with --skip-omo)"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  would run: $OMOS_CMD"
  else
    if command -v bun >/dev/null 2>&1 || command -v npx >/dev/null 2>&1; then
      bash -c "$OMOS_CMD" || echo "  OMOS install failed — plain opencode still works; see opencode-methodology/docs/omos.md"
    else
      echo "  no bun/npx found — skipping OMOS; install manually (docs/omos.md)"
    fi
  fi
else
  echo "  OMOS skipped (--skip-omo)"
fi

# ─── 8. verification ─────────────────────────────────────────────────────────
log "Verification checklist"
check() { # desc path
  if [[ -e "$2" ]]; then ok "$1: $2"; else echo "  MISSING  $1: $2"; fi
}
check "commands"        "$HOME/.config/opencode/commands/code-review.md"
check "get-started cmd" "$HOME/.config/opencode/commands/get-started.md"
check "humanizer"       "$HOME/.agents/skills/humanizer/SKILL.md"
check "humanizer-zh"    "$HOME/.agents/skills/humanizer-zh/SKILL.md"
if [[ "$SHARED_WIKI" -eq 1 ]]; then
  check "wiki skills (shared)" "$HOME/.agents/skills/wiki/SKILL.md"
else
  check "wiki skills (profile)" "$HOME/.agents/profiles/wiki/skills/wiki/SKILL.md"
fi
check "skill runtime"   "$HOME/.config/opencode/.scripts/venv-manager.sh"
check "profiles.yaml"   "$HOME/.agents/profiles.yaml"

log "Next steps"
cat <<'EOF'
  1. PATH — ensure ~/.local/bin is on PATH so `agentctl` resolves.
  2. Providers/models — add YOUR providers to ~/.config/opencode/opencode.json[c].
     Keep API keys out of git. MCP secrets stay in the environment
     (OBSIDIAN_API_KEY, …), never in profiles.yaml.
  3. Wiki profile — `agentctl --profile wiki opencode` or `omp --profile wiki`.
     Docs: opencode-methodology/docs/skill-profiles.md
  4. Project rules — create repo-root AGENTS.md (the only canonical rules file);
     point the Agent at your vault path there if you use wiki skills.
  5. Smoke test — opencode: /get-started, /code-review; wiki: wiki-query on a
     non-sensitive vault; writing: humanize a short draft.
  6. Docs — read ~/src/openrafa/opencode-methodology/README.md (bilingual).
EOF
