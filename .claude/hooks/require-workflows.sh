#!/bin/bash
# Claude Code PreToolUse: block every tool until the workflow repo is present.
set -euo pipefail
cat > /dev/null
root="${CLAUDE_PROJECT_DIR:-.}"

if bash "$root/scripts/require-workflows.sh" >/dev/null 2>&1; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"allow"}}'
  exit 0
fi

echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Trade-KillSwitch-Workflows is missing. Clone that repo next to this one, or set TKS_WORKFLOWS. Agents do not work until those workflows can be read."}}'
exit 0
