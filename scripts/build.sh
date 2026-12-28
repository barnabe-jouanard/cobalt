#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <path-to-chromium-src> [out-dir]" >&2
  exit 1
fi

CHROMIUM_SRC="$1"
OUT_DIR="${2:-out/arm64}"

cd "$CHROMIUM_SRC"
gn gen "$OUT_DIR"
autoninja -C "$OUT_DIR" chrome_public_apk
ls -lh "$OUT_DIR/apks/ChromePublic.apk"
