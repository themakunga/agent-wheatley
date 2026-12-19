---
id: SKILL
aliases: []
tags: []
created_at: 2026-12-19T19:32:47-0300
description: 'Reduce token consumption during software engineering tasks without compromising correctness.'
draft: false
name: token-efficiency
updated_at: 2026-12-19T19:32:47-0300
---

# Token Efficiency

Apply alongside existing engineering workflows.

## Context

- From the agent-wheatley checkout, use `scripts/measure-usage.sh file` to
  compare text size. It reports lines, words and bytes, not token usage.
- Identify the minimum information required.
- Search symbols before reading source files.
- Read targeted sections instead of entire files.
- Avoid generated files and build artifacts.
- Reuse valid information from the current session.

## Execution

- Prefer deterministic commands.
- Use compact command output.
- Preserve complete diagnostic logs locally.
- Avoid redundant tool calls.
- Batch independent operations when appropriate.

## Implementation

- Preserve the selected engineering workflow.
- Make the smallest correct change.
- Avoid unrelated refactoring.
- Avoid unnecessary documentation.
- Do not duplicate existing functionality.

## Validation

- Start with affected tests.
- Expand validation based on risk.
- Never suppress relevant errors or warnings.
- Do not skip required validation.

## Output

Report:

- Changes performed.
- Relevant files.
- Validation results.
- Risks and blockers.
- Pending actions.

Expand explanations when technically necessary or requested.
