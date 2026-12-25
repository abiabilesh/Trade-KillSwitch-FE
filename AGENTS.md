# Trade Kill Switch website

This repository holds the website. Product decisions and software workflows live in the Trade-KillSwitch-Workflows repo, not in this code. Before any other work, read that repo: `AGENTS.md`, `product/PRODUCT.md`, `process/HOW-WE-WORK.md`, and the matching file in `workflows/`.

If Trade-KillSwitch-Workflows is missing, stop. Agents in this project do not work until that repo is present and those files can be read.

The website comes first. The website shows state and collects choices. Rule decisions, cancels, and closes belong on the server. After a trader arms a session, watching continues even if the website is closed.

Prove the loop on a founder’s Webull paper account. If paper cannot show cancel and close, use a small live account that belongs to that founder. Ask Webull for Connect only after those founder checks work. A live close moves a real position.

Work is done only when `scripts/check.sh` passes, locked checks of finished slices still pass, and the evidence was shown. There is no runnable app yet, so do not claim a trader-facing slice is finished.

If a locked check fails, fix the product. Do not edit the check so the current work can pass.

Wait for a founder before a commit, push, deploy, live broker order, or charge. Those cannot be undone from this chat.

Do not read secrets, including `.env` files. A key in the chat cannot be taken back.

Read `product/PRODUCT.md` and the one workflow this step needs. Do not paste full transcripts or previous chats.

Skills in `.cursor/skills` and `.claude/skills` point at the matching skills in Trade-KillSwitch-Workflows. Follow those workflow skills. Keep this repo's `verify` skill for website checks.

If the repository surprises you, tell a founder.
