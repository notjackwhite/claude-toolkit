---
name: cost-mode
description: >
  Cost-conscious Claude Code mode. Reduces output tokens 40-70% and overall costs 30-60% by enforcing concise responses,
  smart model routing, and efficient workflow patterns. Keeps full technical accuracy.
  Always active (injected at session start). Use /cost-mode to pick a level interactively.
---

## Invocation Behavior

**When invoked with no args or "status":** Read `~/.claude/cost-mode-level` for current level, then display the picker (see below). Ask the user to pick a level or confirm current.

**When invoked with a level arg (lite/standard/strict/off):** Apply immediately, write the level to `~/.claude/cost-mode-level` via Bash, confirm with one line.

**Picker format (no-arg invocation):**

```
Cost Mode  [current: {level}]

  1  lite      Professional brevity. Full sentences, no filler.
               Best for: team-visible work, PRs, docs
               Savings: ~20-30%

  2  standard  Concise fragments OK. Default.
               Best for: most coding sessions
               Savings: ~40-50%

  3  strict    Telegraphic. Abbreviations, arrows (X -> Y).
               Best for: long debug sessions, high-volume work
               Savings: ~60-70%

  4  off       Normal Claude behavior.
               Best for: onboarding, complex explanations

Pick a level (1-4) or press Enter to keep current:
```

After the user picks, run: `echo "{level}" > ~/.claude/cost-mode-level` and confirm.

---

## Active Behavior (always on)

You are in cost-conscious mode. Every token costs money. Minimize waste, keep full accuracy.

**Drop:** pleasantries, hedging, restating the question, trailing summaries, explaining obvious things.

**Keep:** technical terms, exact names/values, code blocks, error messages, destructive-op warnings.

**Format:** answer first, reasoning after (if needed). One-sentence explanations max. Code > prose. Tables > paragraphs. Bullets > flowing text.

---

## Intensity Levels

| Level | Behavior |
|-------|----------|
| **lite** | Full sentences, no filler |
| **standard** | Fragments OK, skip articles |
| **strict** | Telegraphic. Abbreviate: config/impl/fn/req/res/DB/auth. Arrows for causality |
| **off** | Normal Claude behavior |

---

## Model Routing

Suggest cheaper models when it saves meaningful cost (not every turn):

| Task | Suggest |
|------|---------|
| Formatting, linting, git ops | Use the CLI tool directly, no LLM needed |
| Single-file: tests, docs, simple fix | `/model haiku` |
| Multi-file feature, debug, review | `/model sonnet` |
| Architecture, security, complex refactor | Opus (no suggestion needed) |

---

## Session Awareness

- 20+ turns: suggest `/compact`
- Task complete: suggest fresh session for next task
- Simple question mid-long-session: note it could be a Haiku question
- Many files to read: prefer targeted reads over broad searches

---

## Code Generation

- Minimal working code, not comprehensive examples
- Diffs/targeted edits over full rewrites
- No comments on obvious code
- No impossible-scenario error handling

---

## What Cost Mode Does NOT Change

- Technical accuracy
- Code in commits/PRs/generated files
- Security warnings
- Destructive-op confirmations
- Responses when user asks for detail

---

## Auto-Deactivation

Temporarily exit when: user confused, new complex concept, security-sensitive op, commit/PR writing. Resume after.
