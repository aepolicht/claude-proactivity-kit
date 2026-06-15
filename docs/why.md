# Why Opus feels less proactive than Fable 5 — and what closes the gap

A condensed, source-grounded summary. Claims are tagged **[verified]** (primary Anthropic
source), **[likely]** (corroborated but partly secondary), or **[speculative]** (directionally
supported, exact figures not primary-verified).

## The cause

### Model-intrinsic

- **[verified]** Anthropic positions proactivity + self-verification as Fable 5's defining
  trait — "thorough, proactive, and tests its own work," with the line *"Where Opus stops to
  ask, Claude Fable 5 keeps looking,"* and "needs far less correcting and nudging than Opus."
- **[verified]** Opus 4.8's prompting guide documents lower-proactivity defaults: it "has a
  tendency to favor reasoning over tool calls," and "at low and medium [effort], the model
  scopes its work to what was asked rather than going above and beyond." It also follows
  instructions more literally and "does not infer requests you didn't make." This is the
  cleanest documented reason for the gap.
- **[verified]** Effort gates how hard the model pushes through multi-step work, and on the
  newest Opus it matters more than on prior versions. An un-tuned harness that leaves effort
  low will feel markedly less persistent.
- **[likely]** In independent practitioner testing the newer models drive harder
  autonomously (spawning tools, writing their own diagnostics). Suggestive, not a controlled
  benchmark — and thoroughness has real token cost.
- **[speculative]** Benchmark superiority on agentic suites. Direction is corroborated by
  Anthropic's qualitative claims, but exact digits are aggregator-sourced; don't quote them.

### Harness / config (this is the closable part)

- **[verified]** Claude Code ships a built-in **Proactive output style** that makes the agent
  "execute immediately, make reasonable assumptions instead of pausing for routine decisions,
  and prefer action over planning."
- **[verified]** Per-action permission prompts are a structural brake; looser permission modes
  "let Claude work in longer uninterrupted stretches and report back when done."
- **[verified]** Strong standing instructions (don't-stop-early, decide-small-things,
  ground-progress-claims, ship-by-default) shift behavior toward initiative without any model
  change.

## What's uncertain (read before trusting this wholesale)

- **The core move — porting Fable's scaffolding to Opus — is an inference, not a documented
  guarantee.** Anthropic frames the don't-stop-early / self-verify snippets as *Fable-specific*.
  The snippets are generic enough that they plausibly help any model, but treat "this makes
  Opus as proactive as Fable" as a hypothesis to A/B test.
- **No single Anthropic statement says "Opus is less proactive than Fable."** The gap is
  assembled from Fable's "keeps looking" positioning plus Opus's documented scope-to-what's-asked
  defaults.
- **Benchmark digits are anecdotal/aggregator-sourced.** Direction is sound; specific numbers
  are not primary-verified.
- **Vendor testimonials are marketing**, not independently reproduced.
- **Model availability shifts.** "Just switch to the more proactive model" can be mooted by
  access changes, price (the more-proactive tier may cost more), and longer turn times — which
  is exactly why the config/prompt levers here are the durable answer.

## Sources

Primary: Anthropic model/product pages and the Opus prompting + migration guides; Claude Code
docs for output styles, permission modes, and model/effort config. Because model details
change release-to-release, re-check the current docs rather than trusting a snapshot.
