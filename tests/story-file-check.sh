#!/usr/bin/env bash
# Checks that every row in docs/requirements/stories.md points at a story file
# that exists and starts with a "# Status:" line.
# Usage: tests/story-file-check.sh [repo root]   (default: this repo)
set -u
root="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
list="$root/docs/requirements/stories.md"
[ -f "$list" ] || { echo "Story list not found: docs/requirements/stories.md"; exit 1; }

count=0
problems=0
while IFS= read -r file; do
  count=$((count + 1))
  if [ -z "$file" ] || [ "${file%.feature}" = "$file" ]; then
    echo "Not a story file path in a story row: '$file'"
    problems=$((problems + 1))
  elif [ ! -f "$root/$file" ]; then
    echo "Missing story file: $file"
    problems=$((problems + 1))
  elif ! head -n 1 "$root/$file" | grep -q '^# Status:'; then
    echo "No status line at the top of: $file"
    problems=$((problems + 1))
  fi
# Every table row is a story row, except the header (first row) and the |---| line.
done < <(awk -F'|' '
  /^[ \t]*\|/ {
    n++
    if (n == 1) next
    if ($0 ~ /^[ \t]*\|[-: |]+\|[ \t\r]*$/) next
    f=$4; gsub(/^[ \t]+|[ \t\r]+$/, "", f); print f
  }' "$list")

if [ "$problems" -gt 0 ]; then
  echo "Story file check failed: $problems problem(s) in $count stories."
  exit 1
fi
echo "Story file check passed: $count stories checked."
