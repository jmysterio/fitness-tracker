#!/usr/bin/env bash
# Tests for tests/story-file-check.sh, one per scenario in
# docs/requirements/features/story-file-check.feature.
set -u
here="$(cd "$(dirname "$0")" && pwd)"
check="$here/story-file-check.sh"
failed=0

# Makes a throwaway repo with one story row and returns its path.
make_repo() {
  local dir; dir="$(mktemp -d)"
  mkdir -p "$dir/docs/requirements/features"
  printf '| Story | Epic | File | Status | Updated |\n|---|---|---|---|---|\n| Sample | none | docs/requirements/features/sample.feature | Ready to build | 2026-12-19 |\n' \
    > "$dir/docs/requirements/stories.md"
  echo "$dir"
}

result() { # name, ok
  if [ "$2" = yes ]; then echo "PASS: $1"; else echo "FAIL: $1"; failed=1; fi
}

name="Every story row points at a story file with a status line"
repo="$(make_repo)"; printf '# Status: draft\nFeature: Sample\n' > "$repo/docs/requirements/features/sample.feature"
out="$("$check" "$repo")"; code=$?
ok=no; [ $code -eq 0 ] && echo "$out" | grep -q '1 stories checked' && ok=yes
result "$name" $ok
# The same scenario on this repo's real story list.
out="$("$check")"; code=$?
ok=no; [ $code -eq 0 ] && echo "$out" | grep -Eq '[0-9]+ stories checked' && ok=yes
result "$name (this repo's story list)" $ok
rm -rf "$repo"

name="A story row points at a missing file"
repo="$(make_repo)"
out="$("$check" "$repo")"; code=$?
ok=no; [ $code -ne 0 ] && echo "$out" | grep -q 'docs/requirements/features/sample.feature' && ok=yes
result "$name" $ok
rm -rf "$repo"

name="A story row points at a missing file (path doesn't end in .feature)"
repo="$(make_repo)"; sed -i 's/sample\.feature/sample.featur/' "$repo/docs/requirements/stories.md"
out="$("$check" "$repo")"; code=$?
ok=no; [ $code -ne 0 ] && echo "$out" | grep -q 'sample.featur' && ok=yes
result "$name" $ok
rm -rf "$repo"

name="A story file has no status line"
repo="$(make_repo)"; printf 'Feature: Sample\n' > "$repo/docs/requirements/features/sample.feature"
out="$("$check" "$repo")"; code=$?
ok=no; [ $code -ne 0 ] && echo "$out" | grep -q 'docs/requirements/features/sample.feature' && ok=yes
result "$name" $ok
rm -rf "$repo"

exit $failed
