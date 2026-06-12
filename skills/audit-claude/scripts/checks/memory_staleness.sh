#!/usr/bin/env bash
# Check for memory files with mtime > 30 days
THRESHOLD=${CLAUDE_AUDIT_MEMORY_DAYS:-30}
MEMORY_DIR="$HOME/.claude/projects/$(echo "$HOME" | tr '/' '-')/memory"
found=0
while IFS= read -r -d '' f; do
    age=$(( ( $(date +%s) - $(stat -f %m "$f") ) / 86400 ))
    if (( age > THRESHOLD )); then
        echo "  STALE ($age d): ${f#$HOME/.claude/}"
        found=$((found + 1))
    fi
done < <(find "$MEMORY_DIR" -name "*.md" -not -name "MEMORY.md" -print0 2>/dev/null)
(( found == 0 )) && echo "  OK: all memories under ${THRESHOLD}d"
