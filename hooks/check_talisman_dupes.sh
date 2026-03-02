#!/usr/bin/env bash
set -euo pipefail

FILE=".talismanrc"

dupes=$(grep -E "^[[:space:]]*- filename:" "$FILE" \
  | sed -E "s/^[[:space:]]*- filename:[[:space:]]*//" \
  | sort | uniq -d)

if [ -n "$dupes" ]; then
  echo "Duplicate filename entries in .talismanrc:"
  echo "$dupes"
  exit 1
fi