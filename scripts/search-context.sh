#!/usr/bin/env bash
set -u
if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo 'Usage: search-context.sh pattern [path]' >&2
  exit 2
fi
rg -n --hidden --glob '!**/.git/**' --glob '!**/node_modules/**' --glob '!**/vendor/**' \
  --glob '!**/dist/**' --glob '!**/build/**' --glob '!**/coverage/**' --glob '!**/.env*' \
  --glob '!*.pem' --glob '!*.key' -- "$1" "${2:-.}"
