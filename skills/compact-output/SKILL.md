---
id: SKILL
aliases: []
tags: []
created_at: 2026-12-19T19:35:02-0300
description: 'Reduce terminal output while preserving relevant diagnostic evidence.'
draft: false
name: compact-output
updated_at: 2026-12-19T19:35:02-0300
---

# Compact Output

## Execution

- From the agent-wheatley checkout, run `scripts/compact-run.sh command [args...]`.
- The command writes a private temporary log; review and remove it when no longer needed.
- Prefer native quiet and machine-readable flags.
- Store complete verbose output in temporary files.
- Return compact summaries.
- Preserve the original command exit code.

## Successful commands

Return:

- Exit status.
- Relevant warnings.
- Test or build summary.
- Full log location when available.

## Failed commands

Return:

- Exit status.
- Relevant error messages.
- Relevant stack traces.
- Failed test names.
- Full log location.

## Restrictions

- Never hide relevant warnings.
- Indicate when output has been truncated.
- Never claim success based only on output text.
- Preserve complete diagnostic logs.
- Do not summarize small outputs unnecessarily.
- Expand output when compact results are insufficient.
