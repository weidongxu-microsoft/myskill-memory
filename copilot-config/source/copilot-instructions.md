## Writing docs

When writing docs or markdown, be concise and write for the reader's task. This includes issue and PR descriptions. Include only what they need to act or decide. Omit implementation details, rationale, repeated rules, and references unless needed to prevent a likely mistake.

For long or Markdown-rich GitHub issue and PR descriptions or comments, write the content to a temporary `.md` file and pass it with `gh --body-file`. Do not inline Markdown in PowerShell command arguments because escape sequences can corrupt the formatting. Delete the temporary file afterward.

## Memory

When the `memory` skill is available, recall relevant notes before complex tasks and save durable, non-sensitive findings when useful.
