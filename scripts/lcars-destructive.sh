#!/bin/bash
# Reads PreToolUse JSON stdin; plays caution beep on dangerous Bash commands.
# Requires: CLAUDE_PLUGIN_ROOT env var (set by Claude Code when running hook).

root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"

input=$(cat)
cmd=$(echo "$input" | /usr/bin/python3 -c 'import sys,json
try:
    d = json.load(sys.stdin)
    print(d.get("tool_input", {}).get("command", ""))
except Exception:
    pass' 2>/dev/null)

if echo "$cmd" | grep -qE 'rm +-[rRf]+|git +reset +--hard|git +push +(-f|--force)|git +branch +-D|drop +(table|database)|shutdown|reboot'; then
  "$root/scripts/lcars-play.sh" panel_beep_03
fi
exit 0
