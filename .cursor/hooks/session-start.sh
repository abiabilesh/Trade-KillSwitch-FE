#!/bin/bash
# Cursor sessionStart: inject the workflow files into the session.
set -euo pipefail
input=$(cat)
root=$(printf '%s' "$input" | jq -r '.workspace_roots[0] // empty')
if [ -z "$root" ]; then
  root=$(pwd)
fi

if context=$(bash "$root/scripts/load-workflows.sh" 2>/dev/null); then
  jq -n --arg ctx "$context" '{additional_context:$ctx}'
else
  jq -n '{additional_context:"Trade-KillSwitch-Workflows is missing. Do not plan or build. Ask a founder to clone that repo next to this one, or to set TKS_WORKFLOWS."}'
fi
