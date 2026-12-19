#!/bin/bash
# Block the agent from reading secret files.
set -euo pipefail
input=$(cat)
path=$(printf '%s' "$input" | jq -r '.file_path // empty')
base=$(basename "$path")

deny() {
  jq -n --arg msg "$1" '{permission:"deny", user_message:$msg}'
  exit 0
}

case "$base" in
  .env|.env.*) deny "Secret files stay closed. Ask a founder if a fake test value is needed." ;;
esac

case "$path" in
  */.env|*/.env.*) deny "Secret files stay closed. Ask a founder if a fake test value is needed." ;;
esac

echo '{"permission":"allow"}'
