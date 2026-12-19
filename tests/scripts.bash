#!/usr/bin/env bash
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/skill" "$tmp/node_modules"
printf '%s\n' '---' 'name: example' '---' 'Secret body' > "$tmp/skill/SKILL.md"
printf '%s\n' 'needle' > "$tmp/visible"
printf '%s\n' 'needle' > "$tmp/.env"
printf '%s\n' 'needle' > "$tmp/node_modules/hidden"
"$root/scripts/inspect-skill.sh" "$tmp/skill" > "$tmp/metadata"
grep -q 'name: example' "$tmp/metadata"
if grep -q 'Secret body' "$tmp/metadata"; then exit 1; fi
"$root/scripts/search-context.sh" needle "$tmp" > "$tmp/matches"
grep -q 'visible' "$tmp/matches"
if grep -qE 'node_modules|\.env' "$tmp/matches"; then exit 1; fi
"$root/scripts/measure-usage.sh" "$tmp/visible" | grep -q 'Token count is not measured'
if TMPDIR="$tmp" "$root/scripts/compact-run.sh" sh -c 'echo failure; exit 7' > "$tmp/result"; then exit 1; else status=$?; fi
[ "$status" -eq 7 ]
grep -q 'failure' "$tmp/result"
grep -q 'Exit status: 7' "$tmp/result"
mkdir -p "$tmp/bin"
printf '#!/bin/sh\nprintf "native:%%s\\n" "$1"\n' > "$tmp/bin/wheatley-test-tool"
printf '#!/bin/sh\nprintf "nix:%%s\\n" "$*"\n' > "$tmp/bin/nix"
chmod +x "$tmp/bin/wheatley-test-tool" "$tmp/bin/nix"
PATH="$tmp/bin:$PATH" "$root/scripts/run-in-dev-shell.sh" wheatley-test-tool argument | grep -q 'native:argument'
PATH="$tmp/bin:$PATH" "$root/scripts/run-in-dev-shell.sh" wheatley-missing argument | grep -q 'nix:develop --command wheatley-missing argument'
echo 'Script checks passed.'
