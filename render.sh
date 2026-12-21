#!/usr/bin/env bash
# Render an HTML teaching doc to PDF using headless Chrome.
# Usage:  ./render.sh <name>        # renders html/<name>.html -> outputs/<name>.pdf
#         ./render.sh Angular_10_Lifecycle_Hooks
set -euo pipefail

ROOT="D:/Claude Projects/Teaching Guide"
CHROME="/c/Program Files/Google/Chrome/Application/chrome.exe"
[ -x "$CHROME" ] || CHROME="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"

name="${1:?Usage: ./render.sh <doc-name-without-extension>}"
in="$ROOT/html/$name.html"
out="$ROOT/outputs/$name.pdf"

[ -f "$in" ] || { echo "Missing: $in"; exit 1; }

# Convert to Windows paths for Chrome
win_in="$(cygpath -w "$in" 2>/dev/null || echo "$in")"
win_out="$(cygpath -w "$out" 2>/dev/null || echo "$out")"

"$CHROME" --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$win_out" "$win_in" 2>/dev/null

echo "Rendered -> $out"
