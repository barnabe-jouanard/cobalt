#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <path-to-chromium-src>" >&2
  exit 1
fi

CHROMIUM_SRC="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_DIR="$(cd "$SCRIPT_DIR/../patches" && pwd)"

cd "$CHROMIUM_SRC"
for p in "$PATCH_DIR"/00*.patch; do
  echo "Applying $(basename "$p")..."
  git apply --check "$p"
  git apply "$p"
done
echo "All Cobalt patches applied cleanly."
