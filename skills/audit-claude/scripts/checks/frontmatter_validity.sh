#!/usr/bin/env bash
# Check required frontmatter in skills, agents, and memory files
CLAUDE="$HOME/.claude"
found=0

check_field() {
    local file="$1" field="$2"
    if ! grep -q "^${field}:" "$file" 2>/dev/null; then
        echo "  MISSING ${field}: ${file#$CLAUDE/}"
        found=$((found + 1))
    fi
}

# Skills: require name + description
for f in "$CLAUDE"/skills/*/SKILL.md; do
    [[ -f "$f" ]] || continue
    check_field "$f" name
    check_field "$f" description
done

# Memory files: require name + description + type
for f in "$CLAUDE"/projects/$(echo "$HOME" | tr '/' '-')/memory/*.md; do
    [[ -f "$f" ]] || [[ "${f##*/}" == "MEMORY.md" ]] && continue
    check_field "$f" name
    check_field "$f" description
    check_field "$f" type
done

(( found == 0 )) && echo "  OK: all frontmatter valid"
