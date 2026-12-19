#!/usr/bin/env bash
set -eu

if command -v "$1" >/dev/null 2>&1; then
  exec "$@"
fi

exec nix develop --command "$@"
