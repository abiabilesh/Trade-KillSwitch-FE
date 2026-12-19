#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
need() {
  if [ ! -e "$1" ]; then
    echo "missing $1" >&2
    fail=1
  fi
}

need AGENTS.md
need CLAUDE.md
need REVIEW.md
need scripts/check.sh
need scripts/require-workflows.sh
need scripts/load-workflows.sh
need .claude/settings.json
need .claude/hooks/on-stop.sh
need .claude/hooks/require-workflows.sh
need .claude/hooks/session-start.sh
need .cursor/hooks.json
need .cursor/hooks/require-workflows.sh
need .github/workflows/check.yml

if ! bash scripts/require-workflows.sh >/dev/null; then
  fail=1
fi

if [ -f .claude/settings.json ]; then
  python3 -c 'import json,sys; json.load(open(".claude/settings.json"))' || fail=1
fi

if [ -f package.json ] || [ -f pyproject.toml ] || [ -f go.mod ]; then
  echo "application files exist, but scripts/check.sh has no test command yet. A founder must update this script." >&2
  fail=1
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if git ls-files | grep -E '(^|/)\.env(\.|$)' >/dev/null; then
    echo "a .env file is tracked by git" >&2
    fail=1
  fi
fi

if [ "$fail" -ne 0 ]; then
  echo "scripts/check.sh failed" >&2
  exit 1
fi

echo "scripts/check.sh passed"
