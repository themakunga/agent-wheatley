---
id: AGENTS
aliases: []
tags: []
created_at: 2026-12-19T19:32:20-0300
draft: false
updated_at: 2026-12-19T19:32:20-0300
---

# Global Engineering Agent Policy

## Token efficiency

- Optimize context usage without sacrificing correctness or security.
- Search before reading.
- Read only relevant files and line ranges.
- Avoid repeated reads of unchanged files.
- Prefer deterministic local tools over model-based processing.
- Filter verbose command output while preserving complete logs.
- Do not reproduce code already written to disk.
- Avoid unnecessary explanations and progress narration.

## Skill orchestration

- Select the smallest sufficient set of skills.
- Prefer one primary workflow skill.
- Load supporting skills only when required.
- Avoid activating overlapping workflows unnecessarily.
- Preserve the behavior of existing skills.
- Load references progressively.
- Do not read every installed SKILL.md to select a skill.

## Engineering workflow

- Inspect existing code before implementing changes.
- Follow repository conventions.
- Prefer minimal and maintainable implementations.
- Avoid speculative abstractions and dependencies.
- Run targeted tests before full test suites.
- Expand validation according to risk.
- Review relevant changes before completing the task.

## Context management

- Reuse valid repository metadata.
- Invalidate cached information when source files change.
- Treat current source code as authoritative.
- Persist important decisions only when useful.
- Never store credentials or sensitive information in caches.

## Development environment

- Use the repository's Nix development shell.
- Prefer tools provided by the flake.
- Do not install global dependencies.
- Do not update flake.lock automatically.
- Avoid repeatedly initializing the development environment.

## Formatting and validation

- Respect existing repository dotfiles.
- Never modify linting rules to bypass errors.
- Run pre-commit against affected files first.
- Do not bypass Git hooks.
- Do not introduce Husky.
- Avoid repeated validation of unchanged files.

## Spell checking

- Use CSpell for English and Spanish content.
- Check affected files first.
- Reuse the existing CSpell cache.
- Prefer installed technical dictionaries.
- Add valid project terms to .cspell/words.txt.
- Never whitelist actual spelling mistakes.

## Responses

- Report changes, validation results, risks and blockers.
- Reference file paths and line numbers when useful.
- Do not repeat the user's request.
- Do not claim successful execution without evidence.
- Never sacrifice correctness to satisfy a token budget.
