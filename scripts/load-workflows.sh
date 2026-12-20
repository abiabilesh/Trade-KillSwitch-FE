#!/bin/bash
# Load the short workflow rubric every agent in this repo must use.
set -euo pipefail
root=$(bash "$(dirname "$0")/require-workflows.sh")

echo "Workflow repo: $root"
echo
echo "Read product/PRODUCT.md and the matching file in workflows/ before work."
echo "Follow workflows/07-lock-checks.md on later changes to a finished slice."
echo "Do not paste those files back into the chat."
echo
for file in \
  AGENTS.md \
  process/HOW-WE-WORK.md
do
  echo "===== $file ====="
  cat "$root/$file"
  echo
done
