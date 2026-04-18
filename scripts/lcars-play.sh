#!/bin/bash
# LCARS sound player — non-blocking.
# Usage: lcars-play.sh <sound-name-without-ext>
# Requires: CLAUDE_PLUGIN_ROOT env var (set by Claude Code when running hook).

root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
sound="$root/sounds/$1.wav"

[ -f "$sound" ] && afplay "$sound" >/dev/null 2>&1 &
exit 0
