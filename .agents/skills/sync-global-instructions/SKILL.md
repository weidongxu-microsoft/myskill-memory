---
name: sync-global-instructions
description: Install or sync this repository's versioned global instruction into the local GitHub Copilot CLI configuration.
---

# Sync global instructions

1. From this checkout, run `.\copilot-config\install.ps1`. It compares the repository instruction with `$HOME\.copilot\copilot-instructions.md` before writing.
2. If the installed file differs, leave it in place. Explain that it can be merged locally or that explicit replacement with `.\copilot-config\install.ps1 -Replace` will save a backup first. Do not replace it without the user's approval.
3. Report the result and tell the user to start a new Copilot CLI session if the instruction changed.

Never copy local instructions, backups, or other global configuration into this repository.
