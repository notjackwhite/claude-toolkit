#!/usr/bin/env bash
# ~/.claude health audit — surfaces issues, never auto-deletes
CLAUDE="$HOME/.claude"
CHECKS="$(cd "$(dirname "$0")/checks" && pwd)"

section() { echo; echo "## $1"; }

section "Memory staleness"
bash "$CHECKS/memory_staleness.sh"

section "Permission duplicates"
bash "$CHECKS/permission_dupes.sh"

section "Dead storage"
bash "$CHECKS/dead_storage.sh"

section "Orphan plans"
bash "$CHECKS/orphan_plans.sh"

section "Frontmatter validity"
bash "$CHECKS/frontmatter_validity.sh"

section "Git workflow"
cd "$CLAUDE" || exit 1
uncommitted=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
last_commit_days=$(( ( $(date +%s) - $(git log -1 --format=%ct 2>/dev/null || echo $(date +%s)) ) / 86400 ))
hooks_in_settings=$(python3 -c "
import json
with open('settings.json') as f: s = json.load(f)
hooks = []
for event, groups in s.get('hooks', {}).items():
    for g in groups:
        for h in g.get('hooks', []):
            cmd = h.get('command', '')
            import re
            m = re.search(r'hooks/(\S+\.py)', cmd)
            if m: hooks.append(m.group(1))
print('\n'.join(hooks))
" 2>/dev/null)
missing=0
while IFS= read -r hook; do
    [[ -z "$hook" ]] && continue
    [[ ! -f "$CLAUDE/hooks/$hook" ]] && echo "  MISSING HOOK: hooks/$hook" && missing=$((missing+1))
done <<< "$hooks_in_settings"
(( uncommitted > 0 )) && echo "  UNCOMMITTED: $uncommitted files changed in ~/.claude/"
(( last_commit_days > 30 )) && echo "  STALE GIT: last commit ${last_commit_days}d ago"
(( missing == 0 && uncommitted == 0 && last_commit_days <= 30 )) && echo "  OK"

echo
echo "---"
echo "Run /audit-claude for an interactive summary, or act on items above manually."
