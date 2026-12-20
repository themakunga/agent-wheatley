# Agent Wheatley

![Skills](https://img.shields.io/badge/skills-4-blue)
![Shell](https://img.shields.io/badge/shell-Bash-green)
![Development environment](https://img.shields.io/badge/development-Nix-5277C3?logo=nixos)

Agent Wheatley provides portable engineering skills and small command-line tools
for managing context, selecting workflows, and reducing unnecessary output.

## Skills

| Skill                                                 | Purpose                                                            |
| ----------------------------------------------------- | ------------------------------------------------------------------ |
| [Token Efficiency](skills/token-efficiency/SKILL.md)  | Reduce token usage without sacrificing correctness.                |
| [Skill Router](skills/skill-router/SKILL.md)          | Select relevant skills and avoid overlapping workflows.            |
| [Context Management](skills/context-manager/SKILL.md) | Find relevant repository context with targeted searches.           |
| [Compact Output](skills/compact-output/SKILL.md)      | Summarize command output while retaining a complete temporary log. |

## Tools

Run these commands from the repository root:

```sh
scripts/inspect-skill.sh skills/token-efficiency
scripts/search-context.sh 'pattern' [path]
scripts/measure-usage.sh path/to/file
scripts/compact-run.sh command [args...]
```

`measure-usage.sh` reports lines, words, and bytes; it does not count tokens.
`compact-run.sh` preserves the command's exit status and writes its full output
to a temporary log, which should be reviewed and removed when no longer needed.

## Development

Enter the Nix development shell with `nix develop`. Run `make test` for the
script tests or `make check` for the tests and all pre-commit checks.
