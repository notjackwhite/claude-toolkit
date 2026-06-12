# claude-toolkit

Three Claude Code skills by [@notjackwhite](https://github.com/notjackwhite). MIT licensed.

## Skills

### `audit-claude`
Audits your `~/.claude/` directory and produces a health punch list: stale memory files, permission bloat, dead storage, plan frontmatter issues. Suggests one-line fixes but never auto-applies anything.

**Triggers:** "audit claude", "is my setup healthy", "config audit", "cleanup my claude", "quarterly cleanup"

### `cost-mode`
Activates a cost-conscious response mode that reduces output tokens 40-70% while keeping full technical accuracy. Offers four levels (lite / standard / strict / off) and suggests cheaper models for appropriate tasks.

**Triggers:** `/cost-mode`, or invoked at session start to set a default level

### `verify-end-to-end`
Before declaring any feature "done", traces the full path from trigger to real outcome and checks every external dependency (accounts, credentials, webhooks, payout methods). Produces a chain report marking each hop as verified, assumed, or missing.

**Triggers:** "done", "ready", "deployed", "shipped", "finished setting up"

---

## Install

Copy any skill directory into `~/.claude/skills/`:

```sh
cp -r skills/audit-claude ~/.claude/skills/
cp -r skills/cost-mode ~/.claude/skills/
cp -r skills/verify-end-to-end ~/.claude/skills/
```

Claude Code picks up skills automatically on next session start.

## Support

If these save you time, you can support the work at [ko-fi.com/notjackwhite](https://ko-fi.com/notjackwhite) or via the Sponsor button.

## License

MIT — see [LICENSE](LICENSE).
