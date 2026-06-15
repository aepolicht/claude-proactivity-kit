# Levers — how to apply, in priority order

Impact-per-effort order. Items 1–4 are the core kit; 5–7 are optional, for teams that want
more.

## 1. Persist high effort (trivial)

Effort is the single biggest dial on how hard the model pushes through multi-step work. Set
it via env var — the `effortLevel` field in `settings.json` is unreliable (it is excluded
from the settings enum on some versions and is session-scoped):

```bash
# ~/.zshrc (or ~/.bashrc)
export CLAUDE_CODE_EFFORT_LEVEL=xhigh
```

Prefer `xhigh` over `max`: guidance is to "start at high and iterate"; `max` shows diminishing
returns and is prone to overthinking. `xhigh` is the documented sweet spot for agentic/coding.

## 2. Loosen the default permission mode (trivial)

Per-action permission prompts are a structural brake. In `~/.claude/settings.json`:

```json
"permissions": { "defaultMode": "acceptEdits" }
```

`acceptEdits` auto-approves reads, edits, and common filesystem commands so the model lands
changes without pausing, while still gating destructive Bash. If you also want it nudged to
stop asking clarifying questions, some recent Opus versions support an `"auto"` mode — check
your CLI/docs for eligibility. If it ever feels too loose, revert to `"default"`.

## 3. Turn on the Proactive output style (trivial)

The most direct, model-independent proactivity toggle. In `~/.claude/settings.json`:

```json
"outputStyle": "Proactive"
```

Or run `/config` → Output style → Proactive. Takes effect on a new session / after `/clear`.
Permission prompts still apply, so it's safe to combine with any permission mode.

## 4. Add standing autonomy instructions (low)

Put [`../CLAUDE.autonomy.md`](../CLAUDE.autonomy.md) at `~/.claude/CLAUDE.md` (covers every
project) or paste its `## Autonomy` section into a project `CLAUDE.md`. This is what converts
"capable but cautious" into "drives to done": don't-stop-early, make-small-decisions-yourself,
ground-progress-claims, ship-by-default, no what-next menus — with safety carve-outs intact.

For headless/CI runs where you want maximum weight, pass the same text via
`--append-system-prompt` (system-prompt text outranks `CLAUDE.md`, which is delivered as a
user message).

## 5. `/goal` for long-horizon runs (optional, low)

`/goal` sets a completion condition and keeps the model working toward it — after each turn a
small fast model checks whether the condition holds and starts another turn if not, instead of
returning control. This is the documented don't-stop-early lever for long runs. Give the full
task spec up front in one well-specified turn and run at high effort.

## 6. `Stop` hook for hard enforcement (optional, medium)

Standing instructions are advisory; a `Stop` hook is enforced by the client regardless of what
the model decides. Use it to block stopping while a branch is unmerged or tests are failing —
the only mechanism that *forces* "don't stop until shipped." Keep the script advisory/read-only
at first. (`/goal` is a lighter, session-scoped version of this idea — try it before
hand-rolling a hook.)

## 7. Model-switch fallback (optional)

If config + prompting still aren't enough on a specific high-stakes, long-horizon job and the
cost is acceptable, switching to the more-proactive model tier is near-drop-in (same Messages
API). Caveats: higher price, longer turns, possible API-shape differences (e.g. how the
`thinking` parameter is handled), and access may be restricted — verify before depending on it.

---

### Verify it took

- `outputStyle` / `CLAUDE.md`: start a new session or `/clear`.
- Env var: `source` your profile, then `echo $CLAUDE_CODE_EFFORT_LEVEL`.
- Permission mode: confirm via `/config` or the session's permission indicator.
