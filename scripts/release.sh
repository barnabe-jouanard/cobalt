#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 3 ]; then
  echo "Usage: $0 <tag> <title> <apk-path> [notes-file]" >&2
  echo "Example: $0 v1.0-chrome159 'Cobalt v1.0 — Chrome 159.0.8154.115' /path/to/Cobalt-arm64-v1.0-chrome159.apk" >&2
  exit 1
fi

TAG="$1"
TITLE="$2"
APK_PATH="$3"
NOTES_FILE="${4:-}"
REPO="${COBALT_REPO:-barnabe-jouanard/cobalt}"

if [ ! -f "$APK_PATH" ]; then
  echo "APK not found: $APK_PATH" >&2
  exit 1
fi

if ! [[ "$TITLE" =~ [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+ ]]; then
  echo "ERROR: Release title must contain a 4-part Chromium version (e.g. 159.0.8154.115) for Obtainium version tracking." >&2
  exit 1
fi

STAGE_DIR="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR"' EXIT

APK_NAME="$(basename "$APK_PATH")"
cp "$APK_PATH" "$STAGE_DIR/$APK_NAME"
(cd "$STAGE_DIR" && sha256sum "$APK_NAME" > SHA256SUMS.txt)

echo "Publishing $TAG ($TITLE) to $REPO..."
ARGS=(release create "$TAG" "$STAGE_DIR/$APK_NAME" "$STAGE_DIR/SHA256SUMS.txt" --repo "$REPO" --title "$TITLE")
if [ -n "$NOTES_FILE" ]; then
  ARGS+=(--notes-file "$NOTES_FILE")
else
  ARGS+=(--generate-notes)
fi

gh "${ARGS[@]}"
echo "Release published."
