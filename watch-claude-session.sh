#!/bin/bash
# watch-claude-session.sh

LOGDIR="$HOME/.ai-tools-monitor"

# Find the most recent live stats file
LATEST_STATS=$(ls -t "$LOGDIR"/live_stats_*.json 2>/dev/null | head -1)

if [ -z "$LATEST_STATS" ]; then
    echo "No active Claude Code session found"
    exit 1
fi

echo "Monitoring: $LATEST_STATS"
echo ""

# Watch for changes and display
watch -n 2 "cat $LATEST_STATS | python3 -m json.tool 2>/dev/null"
