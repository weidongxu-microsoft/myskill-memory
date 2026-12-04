# myskill-memory

Local Markdown memory for GitHub Copilot CLI, with a skill to install a minimal global instruction.

## Use memory in a repository

1. Copy `.agents/skills/memory`, `.github/hooks/memory.json`, and the two `memory-*.ps1` hook scripts into the same paths in your repo.
2. Add `.memory/` to your `.gitignore` and create the directory to enable the hooks:

   ```powershell
   New-Item -ItemType Directory -Force .memory
   ```

3. Start a new Copilot CLI session in the repo root. Try “Remember that tests run with `npm test` as `test-command`,” then “Recall memory `test-command`.”

The recall hook lists note names and short summaries when notes exist. The save hook asks Copilot once per request to consider saving durable findings. The hooks use Windows PowerShell; the memory skill also works without them. Deleting the hook config disables automatic recall and save nudges.

Notes stay out of Git by default, but Copilot receives the summaries and any notes it reads. Do not store secrets or sensitive or personal data. `.gitignore` does not untrack previously committed notes.

## Install the global instruction

From this checkout, ask Copilot to “sync global instructions,” or run:

```powershell
.\copilot-config\install.ps1
```

The installer updates only `$HOME\.copilot\copilot-instructions.md`. If it differs, review both versions and merge manually, or rerun with `-Replace` to keep a backup and install the repository version. Use `-WhatIf` to preview a write. Restart Copilot CLI after installing.
