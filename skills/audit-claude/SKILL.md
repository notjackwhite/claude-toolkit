---
name: audit-claude
description: Audits ~/.claude/ and presents a health punch list covering memory staleness, permission bloat, stale hooks, plan frontmatter, and plugin cache waste. Use when checking setup health, doing spring cleaning, reviewing config, or on prompts containing "audit claude", "is my setup healthy", "config audit", "claude config review", "cleanup my claude", "check my claude setup", "quarterly cleanup", "find stale artifacts".
---

# audit-claude

Run the bundled `scripts/audit.sh` (in this skill's base directory) via Bash and present the output as a markdown punch list.

## Steps

1. Run `bash <this skill's base directory>/scripts/audit.sh`
2. Present results grouped by section (Memory, Permissions, Storage, Plans, Frontmatter, Git)
3. For each flagged item, suggest a one-line fix — do NOT auto-apply anything
4. Note items that need user decision (e.g. dead storage deletion requires explicit confirmation)

## Output format

```
## ~/.claude/ Health — <date>

### Memory staleness
- [ ] STALE (45d): projects/.../memory/project_x.md — verify still accurate or remove

### Permissions
- [x] OK

### Dead storage
- [ ] debug/ is 4.8MB — run: rm -rf ~/.claude/debug/*

...
```

Never auto-delete, auto-archive, or auto-modify settings. Surface only.
