#!/usr/bin/env bash
set -u
if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
  echo 'Usage: measure-usage.sh file' >&2
  exit 2
fi
printf 'Lines, words, bytes: '
wc -l -w -c < "$1" || exit 1
echo 'Token count is not measured.'
