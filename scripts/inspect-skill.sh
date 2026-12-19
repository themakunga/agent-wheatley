#!/usr/bin/env bash
set -u
if [ "$#" -ne 1 ] || [ ! -f "$1/SKILL.md" ]; then
  echo 'Usage: inspect-skill.sh skill-directory' >&2
  exit 2
fi
file=$1/SKILL.md
if [ "$(head -n 1 "$file")" != '---' ]; then
  echo 'Missing skill front matter' >&2
  exit 1
fi
awk 'NR == 1 {next} /^---[[:space:]]*$/ {found=1; exit} {print} END {if (!found) exit 1}' "$file"
