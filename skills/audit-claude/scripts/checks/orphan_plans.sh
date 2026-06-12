#!/usr/bin/env bash
# Flag active plans with mtime > threshold, or plans missing status frontmatter
THRESHOLD=${CLAUDE_AUDIT_PLAN_DAYS:-30}
PLANS_DIR="$HOME/.claude/plans"
found=0
for f in "$PLANS_DIR"/*.md; do
    [[ -f "$f" ]] || continue
    status=$(grep -m1 '^status:' "$f" | awk '{print $2}')
    if [[ -z "$status" ]]; then
        echo "  NO-STATUS: ${f##*/}"
        found=$((found + 1))
    elif [[ "$status" == "active" ]]; then
        age=$(( ( $(date +%s) - $(stat -f %m "$f") ) / 86400 ))
        if (( age > THRESHOLD )); then
            echo "  STALE-ACTIVE ($age d): ${f##*/}"
            found=$((found + 1))
        fi
    fi
done
(( found == 0 )) && echo "  OK: all plans have status; no stale active plans"
