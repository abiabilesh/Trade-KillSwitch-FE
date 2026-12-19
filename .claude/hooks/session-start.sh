#!/bin/bash
# Load the workflow repo into the session. Claude Code adds this stdout as context.
set -euo pipefail
cat > /dev/null
root="${CLAUDE_PROJECT_DIR:-.}"

if ! bash "$root/scripts/load-workflows.sh"; then
  echo "Trade-KillSwitch-Workflows is missing. Do not plan or build. Ask a founder to clone that repo next to this one, or to set TKS_WORKFLOWS."
fi
