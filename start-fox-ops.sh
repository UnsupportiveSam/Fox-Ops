#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
PORT="${1:-4173}"
URL="http://localhost:${PORT}/index.html"

echo "Starting FOX OPS local server at ${URL} ..."
if command -v open >/dev/null 2>&1; then
  (sleep 1 && open "${URL}") >/dev/null 2>&1 &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 1 && xdg-open "${URL}") >/dev/null 2>&1 &
fi

python3 -m http.server "${PORT}" --bind 127.0.0.1