#!/bin/bash
# Print the workflow files every agent in this repo must use.
set -euo pipefail
root=$(bash "$(dirname "$0")/require-workflows.sh")

echo "Workflow repo: $root"
echo
for file in \
  AGENTS.md \
  product/PRODUCT.md \
  process/HOW-WE-WORK.md \
  workflows/README.md \
  workflows/02-plan-a-slice.md \
  workflows/03-build-a-slice.md \
  workflows/04-check-done.md \
  workflows/06-check-push.md
do
  echo "===== $file ====="
  cat "$root/$file"
  echo
done
