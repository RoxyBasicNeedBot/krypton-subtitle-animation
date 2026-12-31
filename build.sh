#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$DIR/Krypton-Player-Subtitle-Animation.zip"
PARTS=(manifest.json shaders images presets)

if [[ -d "$DIR/module/fonts" && "${1:-}" != "--no-fonts" ]]; then
  PARTS+=(fonts)
fi

rm -f "$OUT"
(
  cd "$DIR/module"
  zip -r -q "$OUT" "${PARTS[@]}" -x '*.DS_Store' -x 'Thumbs.db'
)
echo "Built $OUT"
