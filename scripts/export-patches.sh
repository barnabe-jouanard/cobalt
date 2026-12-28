#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <path-to-chromium-src> [patch-name]" >&2
  exit 1
fi

CHROMIUM_SRC="$1"
ONLY_PATCH="${2:-}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_DIR="$(cd "$SCRIPT_DIR/../patches" && pwd)"

cd "$CHROMIUM_SRC"
for p in "$PATCH_DIR"/00*.patch; do
  name="$(basename "$p")"
  if [ -n "$ONLY_PATCH" ] && [ "$name" != "$ONLY_PATCH" ]; then
    continue
  fi
  echo "Re-exporting $name..."
  mapfile -t files < <(grep '^diff --git a/' "$p" | sed -E 's|^diff --git a/[^ ]+ b/||')
  if [ "${#files[@]}" -eq 0 ]; then
    echo "No file headers found in $name" >&2
    exit 1
  fi
  git diff --binary -- "${files[@]}" > "$p"
done
echo "Done."
