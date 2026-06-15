#!/usr/bin/env bash
#
# Claude Proactivity Kit installer.
# Applies the Opus -> Fable proactivity levers to your user-level Claude Code config.
# Idempotent. Pass --dry-run to preview without writing.
#
set -euo pipefail

DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SETTINGS="$CLAUDE_DIR/settings.json"
USER_CLAUDE_MD="$CLAUDE_DIR/CLAUDE.md"
KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

note() { printf '%s\n' "$*"; }

note "Claude Proactivity Kit installer (dry-run=$DRY_RUN)"
note "Config dir: $CLAUDE_DIR"
mkdir -p "$CLAUDE_DIR"

# 1) settings.json — merge proactivity keys, preserving everything else.
DRY_RUN="$DRY_RUN" python3 - "$SETTINGS" "$KIT_DIR/settings.snippet.json" <<'PY'
import json, os, sys, time

settings_path, snippet_path = sys.argv[1], sys.argv[2]
dry = os.environ.get("DRY_RUN") == "1"

with open(snippet_path) as f:
    snippet = json.load(f)
try:
    with open(settings_path) as f:
        cur = json.load(f)
except FileNotFoundError:
    cur = {}

before = json.dumps(cur, sort_keys=True)
for k, v in snippet.items():
    if isinstance(v, dict) and isinstance(cur.get(k), dict):
        cur[k] = {**cur[k], **v}   # shallow-merge nested dicts (e.g. permissions)
    else:
        cur[k] = v
after = json.dumps(cur, sort_keys=True)

if before == after:
    print("[settings.json] already up to date")
elif dry:
    print("[settings.json] WOULD update to:")
    print(json.dumps(cur, indent=2))
else:
    if os.path.exists(settings_path):
        bak = f"{settings_path}.bak.{int(time.time())}"
        with open(settings_path) as src, open(bak, "w") as dst:
            dst.write(src.read())
        print(f"[settings.json] backed up to {bak}")
    with open(settings_path, "w") as f:
        json.dump(cur, f, indent=2)
        f.write("\n")
    print("[settings.json] updated")
PY

# 2) Effort env var in the shell profile.
PROFILE="${ZDOTDIR:-$HOME}/.zshrc"
[[ "${SHELL:-}" == *bash* ]] && PROFILE="$HOME/.bashrc"
if [[ -f "$PROFILE" ]] && grep -q "CLAUDE_CODE_EFFORT_LEVEL" "$PROFILE"; then
  note "[env] CLAUDE_CODE_EFFORT_LEVEL already present in $PROFILE"
elif [[ $DRY_RUN == 1 ]]; then
  note "[env] WOULD append 'export CLAUDE_CODE_EFFORT_LEVEL=xhigh' to $PROFILE"
else
  printf '\n# Claude Code: persist agentic effort level\nexport CLAUDE_CODE_EFFORT_LEVEL=xhigh\n' >> "$PROFILE"
  note "[env] appended to $PROFILE (run: source $PROFILE)"
fi

# 3) User-level autonomy instructions — never clobber an existing file.
if [[ -f "$USER_CLAUDE_MD" ]]; then
  note "[CLAUDE.md] $USER_CLAUDE_MD exists — add the '## Autonomy' section from"
  note "            $KIT_DIR/CLAUDE.autonomy.md by hand (not auto-editing your file)."
elif [[ $DRY_RUN == 1 ]]; then
  note "[CLAUDE.md] WOULD create $USER_CLAUDE_MD from CLAUDE.autonomy.md"
else
  cp "$KIT_DIR/CLAUDE.autonomy.md" "$USER_CLAUDE_MD"
  note "[CLAUDE.md] created $USER_CLAUDE_MD"
fi

note ""
note "Done. Start a NEW Claude Code session (or /clear) for outputStyle + CLAUDE.md to apply."
note "Run 'source $PROFILE' (or open a new shell) to pick up the effort env var."
