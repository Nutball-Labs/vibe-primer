#!/usr/bin/bash

# Claude Code status line: 5hr%, 7day%, context%
# Reads from ~/.claude/.credentials.json (Linux)
# Caches API calls for 60 seconds

CACHE_FILE="/tmp/claude-statusline-usage.json"
CACHE_AGE=60

# Read stdin (Claude Code pipes JSON here)
INPUT=$(cat)
CTX=$(echo "$INPUT" | jq -r '.context_window.used_percentage // 0' 2>/dev/null)

# Color helpers
color() {
  local pct=$1
  if   (( $(echo "$pct >= 80" | bc -l) )); then echo -e "\033[91m"  # bright red
  elif (( $(echo "$pct >= 50" | bc -l) )); then echo -e "\033[33m"   # yellow
  else echo -e "\033[32m"                                             # green
  fi
}
RESET="\033[0m"

# Make a bar: make_bar <pct> <width>
make_bar() {
  local pct=$1 width=${2:-10}
  local filled=$(echo "$pct $width" | awk '{printf "%d", ($1/100)*$2}')
  local empty=$(( width - filled ))
  printf "%${filled}s" | tr ' ' '▓'
  printf "%${empty}s"  | tr ' ' '░'
}

# Fetch usage (cached)
fetch_usage() {
  local now=$(date +%s)
  if [ -f "$CACHE_FILE" ]; then
    local mtime=$(stat -c %Y "$CACHE_FILE" 2>/dev/null || echo 0)
    if (( now - mtime < CACHE_AGE )); then
      cat "$CACHE_FILE"; return
    fi
  fi
  local creds_file="$HOME/.claude/.credentials.json"
  [ ! -f "$creds_file" ] && return
  local token=$(jq -r '.claudeAiOauth.accessToken // empty' "$creds_file" 2>/dev/null)
  [ -z "$token" ] && return
  local resp=$(curl -sf --max-time 5 "https://api.anthropic.com/api/oauth/usage" \
    -H "Authorization: Bearer $token" \
    -H "anthropic-beta: oauth-2025-04-20" \
    -H "Content-Type: application/json")
  echo "$resp" | jq -e '.five_hour' >/dev/null 2>&1 && echo "$resp" | tee "$CACHE_FILE"
}

USAGE=$(fetch_usage)

FIVE_HR=0; SEVEN_DAY=0
if [ -n "$USAGE" ]; then
  FIVE_HR=$(echo  "$USAGE" | jq -r '.five_hour.utilization  // 0' 2>/dev/null)
  SEVEN_DAY=$(echo "$USAGE" | jq -r '.seven_day.utilization // 0' 2>/dev/null)
fi

# Format output: (5hr: xx%, 7d: xx%, ctx: xx%)
C5=$(color $FIVE_HR)
C7=$(color $SEVEN_DAY)
CC=$(color $CTX)

# Get session cost from stdin
COST=$(echo "$INPUT" | jq -r '.cost.total_cost_usd // 0' 2>/dev/null)
COST_FMT=$(printf '$%.4f' "$COST")

### echo -e "(5hr:${C5}${FIVE_HR}%${RESET} 7d:${C7}${SEVEN_DAY}%${RESET} ctx:${CC}${CTX}%${RESET})"
echo -e "(5hr:${C5}${FIVE_HR}%${RESET} 7d:${C7}${SEVEN_DAY}%${RESET} ctx:${CC}${CTX}%${RESET} ${COST_FMT})"
