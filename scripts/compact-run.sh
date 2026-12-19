#!/usr/bin/env bash
set -u
if [ "$#" -eq 0 ]; then
  echo 'Usage: compact-run.sh command [args...]' >&2
  exit 2
fi
log=$(mktemp "${TMPDIR:-/tmp}/wheatley-log.XXXXXXXX") || exit 1
"$@" >"$log" 2>&1
status=$?
printf 'Exit status: %s\nFull log: %s\n' "$status" "$log"
if [ "$status" -ne 0 ]; then
  echo 'Last 40 lines (output may be truncated):'
  tail -n 40 "$log"
else
  echo 'Warnings and summary (if present):'
  rg -i 'warn(ing)?|error|[0-9]+ (passed|failed|tests?)' "$log" || :
fi
exit "$status"
