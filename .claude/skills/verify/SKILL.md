---
name: verify
description: Check a Trade Kill Switch website change. Use before calling work done, and before a commit a founder asked for.
---

# Verify

There is no runnable website yet. Do not claim a trader-facing slice is finished.

1. Run `scripts/require-workflows.sh` and read the workflow repo files it needs.
2. Run `scripts/check.sh` and show the output.
3. Run the locked checks of finished slices when they exist. If one fails, fix the product. Do not edit the check.
4. When the app can start, replace this skill with the install, start, and click-through steps, including one action that should fail.
