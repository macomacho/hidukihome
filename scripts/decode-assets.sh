#!/usr/bin/env bash
# Media assets are stored in the repository as base64 text (assets-b64/*.b64)
# because the push route used to create this repo only accepts UTF-8 text.
# This script restores them into the Android assets folder before building.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p app/src/main/assets/media
for f in assets-b64/*.b64; do
  out="app/src/main/assets/media/$(basename "$f" .b64)"
  base64 -d "$f" > "$out"
  echo "decoded $out"
done
