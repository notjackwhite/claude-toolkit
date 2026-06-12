#!/usr/bin/env bash
# Report size of dead storage dirs that should stay empty
CLAUDE="$HOME/.claude"
check_dir() {
    local dir="$CLAUDE/$1" threshold="$2"
    if [[ -d "$dir" ]]; then
        size=$(du -sm "$dir" 2>/dev/null | cut -f1)
        if (( size > threshold )); then
            echo "  LARGE: $1/ is ${size}MB (threshold: ${threshold}MB)"
        fi
    fi
}
check_dir debug 1
check_dir paste-cache 1
check_dir file-history 5
check_dir backups 10
check_dir _archive 50
echo "  (run 'du -sh ~/.claude/debug/ ~/.claude/paste-cache/ ~/.claude/file-history/' to verify)"
