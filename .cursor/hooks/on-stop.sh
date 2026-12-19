#!/bin/bash
# Cursor stop hook. Send the agent back when scripts/check.sh fails, up to three times.
set -euo pipefail
input=$(cat)
status=$(printf '%s' "$input" | jq -r '.status // empty')
loop_count=$(printf '%s' "$input" | jq -r '.loop_count // 0')
root=$(printf '%s' "$input" | jq -r '.workspace_roots[0] // empty')

if [ "$status" != "completed" ]; then
  echo '{}'
  exit 0
fi

if [ -n "$root" ]; then
  cd "$root"
fi

if bash scripts/check.sh > /tmp/tks-cursor-check.log 2>&1 < /dev/null; then
  echo '{}'
  exit 0
fi

if [ "$loop_count" -ge 3 ]; then
  echo '{}'
  exit 0
fi

msg="scripts/check.sh failed. Read the output, fix the failure, then stop. $(tail -n 40 /tmp/tks-cursor-check.log | tr '\n' ' ')"
jq -n --arg msg "$msg" '{followup_message:$msg}'
