#!/bin/bash
# Cursor preToolUse: block every tool until the workflow repo is present.
set -euo pipefail
input=$(cat)
root=$(printf '%s' "$input" | jq -r '.cwd // .workspace_roots[0] // empty')
if [ -z "$root" ]; then
  root=$(pwd)
fi

if bash "$root/scripts/require-workflows.sh" >/dev/null 2>&1; then
  echo '{"permission":"allow"}'
  exit 0
fi

msg="Trade-KillSwitch-Workflows is missing. Clone that repo next to this one, or set TKS_WORKFLOWS. Agents do not work until those workflows can be read."
jq -n --arg msg "$msg" '{permission:"deny", user_message:$msg, agent_message:$msg}'
