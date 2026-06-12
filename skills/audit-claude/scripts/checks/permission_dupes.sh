#!/usr/bin/env bash
# Flag permissions in settings.local.json that duplicate settings.json
GLOBAL="$HOME/.claude/settings.json"
LOCAL="$HOME/.claude/settings.local.json"
python3 - "$GLOBAL" "$LOCAL" <<'EOF'
import json, sys
with open(sys.argv[1]) as f: g = set(json.load(f)["permissions"]["allow"])
with open(sys.argv[2]) as f: l = set(json.load(f)["permissions"]["allow"])
dupes = g & l
if dupes:
    for d in sorted(dupes): print(f"  DUPE: {d}")
else:
    print("  OK: no duplicates between settings.json and settings.local.json")
EOF
