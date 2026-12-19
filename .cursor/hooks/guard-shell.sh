#!/bin/bash
# Block shell commands that cannot be undone from this chat.
set -euo pipefail
input=$(cat)
command=$(printf '%s' "$input" | jq -r '.command // empty')

deny() {
  jq -n --arg msg "$1" '{permission:"deny", user_message:$msg, agent_message:$msg}'
  exit 0
}

if printf '%s' "$command" | grep -Eq 'git[[:space:]]+.*--hard|git[[:space:]]+checkout[[:space:]]+--|git[[:space:]]+checkout[[:space:]]+\.|git[[:space:]]+restore|git[[:space:]]+clean|git[[:space:]]+stash[[:space:]]+drop|git[[:space:]]+push[[:space:]]+.*(--force|-f)|gh[[:space:]]+pr[[:space:]]+merge|gh[[:space:]]+api[[:space:]]+.*merge'; then
  deny "This command can throw away work or merge without a founder. Stop and ask."
fi

if printf '%s' "$command" | grep -Eq '(^|[[:space:];|&])(cat|head|tail|less|more|sed|source|\.)[[:space:]].*\.env'; then
  deny "Secret files stay closed."
fi

echo '{"permission":"allow"}'
