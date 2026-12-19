#!/bin/bash
# Claude Code Stop hook. Exit 2 sends the agent back. Give up after three tries.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 2

if bash scripts/check.sh > /tmp/tks-check.log 2>&1 < /dev/null; then
  rm -f /tmp/tks-check.tries
  exit 0
fi

echo try >> /tmp/tks-check.tries
if [ "$(wc -l < /tmp/tks-check.tries)" -gt 3 ]; then
  rm -f /tmp/tks-check.tries
  echo '{"systemMessage": "scripts/check.sh is still failing after three tries"}'
  exit 0
fi

echo "scripts/check.sh failed:" >&2
tail -n 80 /tmp/tks-check.log | tail -c 8000 >&2
echo "If a check is wrong or you cannot reach something, do not work around it. Say what is blocking you." >&2
echo "Checks failed"
exit 2
