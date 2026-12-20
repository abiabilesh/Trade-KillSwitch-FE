#!/bin/bash
# Find the Trade-KillSwitch-Workflows repo. Agents in this repo must use it.
set -euo pipefail

repo_root=$(cd "$(dirname "$0")/.." && pwd)

candidates=()
if [ -n "${TKS_WORKFLOWS:-}" ]; then
  candidates+=("$TKS_WORKFLOWS")
fi
candidates+=(
  "$repo_root/../Trade-KillSwitch-Workflows"
  "$repo_root/../Trade-KillSwitch-Workflows/Trade-KillSwitch-Workflows"
  "$repo_root/.tks-workflows"
)

is_workflow_repo() {
  local root=$1
  [ -f "$root/AGENTS.md" ] &&
    [ -f "$root/product/PRODUCT.md" ] &&
    [ -f "$root/process/HOW-WE-WORK.md" ] &&
    [ -f "$root/workflows/README.md" ] &&
    [ -f "$root/workflows/02-plan-a-slice.md" ] &&
    [ -f "$root/workflows/04-check-done.md" ] &&
    [ -f "$root/workflows/06-check-push.md" ] &&
    [ -f "$root/workflows/07-lock-checks.md" ]
}

for candidate in "${candidates[@]}"; do
  if [ -d "$candidate" ] && is_workflow_repo "$candidate"; then
    (cd "$candidate" && pwd)
    exit 0
  fi
done

cat >&2 <<'EOF'
Trade-KillSwitch-Workflows is required and was not found.
Clone https://github.com/abiabilesh/Trade-KillSwitch-Workflows next to this repo,
or set TKS_WORKFLOWS to that folder.
Agents in this project do not work until that repo is present and readable.
EOF
exit 1
