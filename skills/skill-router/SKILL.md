---
id: SKILL
aliases: []
tags: []
created_at: 2026-12-19T19:33:12-0300
description: 'Select relevant engineering skills and avoid overlapping workflows.'
draft: false
name: skill-router
updated_at: 2026-12-19T19:33:12-0300
---

# Skill Router

## Selection

From the agent-wheatley checkout, run `scripts/inspect-skill.sh skill-directory`
to inspect a skill's front matter before reading its full instructions.

1. Classify the task.
2. Inspect available skill metadata.
3. Select one primary workflow when sufficient.
4. Load supporting skills only when required.
5. Respect explicitly requested skills.

## Routing

| Task                      | Preferred skill               |
| ------------------------- | ----------------------------- |
| Small code change         | implement                     |
| Existing specification    | implement-spec                |
| Test-driven development   | tdd                           |
| Bug investigation         | diagnosing-bugs               |
| Issue classification      | triage                        |
| Code review               | code-review or review-agent   |
| New architecture          | codebase-design               |
| Architecture improvement  | improve-codebase-architecture |
| Domain modeling           | domain-modeling               |
| Specification             | to-spec                       |
| Ticket generation         | to-tickets                    |
| Requirement clarification | grilling                      |
| Session transfer          | handoff                       |
| Merge conflict            | resolving-merge-conflicts     |
| Pre-commit configuration  | setup-pre-commit              |
| Research                  | research                      |

## Constraints

- Verify skill descriptions before routing.
- Treat the routing table as guidance.
- Do not load every skill in a category.
- Avoid multiple review workflows by default.
- Do not generate specifications unless necessary.
- Avoid clarification workflows when requirements are clear.
- Avoid architecture workflows for localized changes.
- Use agent-specific skills only when compatible.
- Never modify system-provided skills.

## Completion

Do not invoke additional skills after completion unless
required by validation, safety, or explicit user requirements.
