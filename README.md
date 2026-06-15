# Claude Proactivity Kit

Make **Claude Code** on **Opus 4.x** behave with **Fable-5-level proactivity** — take
initiative, follow through, self-verify, and stop asking for confirmation on routine steps
— using config and prompt levers, not a model switch.

Portable across projects: nothing here is tied to a particular codebase. Drop it into any
repo, or apply it at the user level so it covers every project at once.

## The gap, in one paragraph

Anthropic positions Fable 5's defining trait as proactivity — *"Where Opus stops to ask,
Claude Fable 5 keeps looking."* Opus 4.8's own prompting guide documents the mirror image:
at low/medium effort it deliberately **scopes work to exactly what was asked**, favors
reasoning over tool calls, follows instructions literally, and "does not infer requests you
didn't make." So the gap is partly a trained default — and largely **closable with config**,
because most of what makes an agent *feel* proactive is the harness setup and the standing
instructions, not the model weights.

## Quick start

**Option A — installer (user-level, covers all projects):**

```bash
./install.sh --dry-run   # preview every change
./install.sh             # apply (backs up settings.json first)
source ~/.zshrc          # pick up the effort env var
# then start a NEW Claude Code session (or /clear) so outputStyle + CLAUDE.md take effect
```

**Option B — by hand** (see [docs/levers.md](docs/levers.md)). Three files:

- `~/.claude/settings.json` — merge [settings.snippet.json](settings.snippet.json)
- your shell profile — `export CLAUDE_CODE_EFFORT_LEVEL=xhigh`
- `~/.claude/CLAUDE.md` (all projects) or a project `CLAUDE.md` — add [CLAUDE.autonomy.md](CLAUDE.autonomy.md)

## The four core levers

| Lever | Where | Effect | Effort |
|---|---|---|---|
| Proactive output style | `settings.json` → `outputStyle: "Proactive"` | Execute immediately, prefer action over planning | trivial |
| Looser permission default | `settings.json` → `permissions.defaultMode: "acceptEdits"` | Lands edits/reads without per-action prompts; destructive Bash still gated | trivial |
| High effort, persisted | env `CLAUDE_CODE_EFFORT_LEVEL=xhigh` | Pushes harder through multi-step work; `xhigh` beats `max` (max overthinks) | trivial |
| Autonomy instructions | `~/.claude/CLAUDE.md` | Don't-stop-early / decide-small-things / ground-claims / ship-by-default | low |

Optional levers (`/goal` for long runs, `Stop` hooks for hard enforcement, and the
model-switch fallback) are in [docs/levers.md](docs/levers.md). The full reasoning, evidence,
and honest caveats are in [docs/why.md](docs/why.md).

## Important caveats

- **This is a well-reasoned port, not a documented guarantee.** Anthropic frames the
  don't-stop-early / self-verify guidance as *Fable-5-specific* scaffolding. Treat "this makes
  Opus as proactive as Fable" as a hypothesis worth A/B testing, not a fact.
- **`effortLevel` in `settings.json` is unreliable** as the effort source of truth — set
  effort via the env var instead.
- **`acceptEdits` is a real posture change** (fewer confirmations). If it ever feels too loose,
  set `defaultMode` back to `"default"`; every other lever still helps.

## What's inside

```
README.md              # you are here
CLAUDE.autonomy.md     # drop-in user-level autonomy instructions
settings.snippet.json  # settings.json keys to merge
install.sh             # idempotent installer (--dry-run supported)
docs/why.md            # the research + caveats
docs/levers.md         # per-lever how-to, including optional levers
```
