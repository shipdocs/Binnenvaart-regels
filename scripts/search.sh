#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ $# -lt 1 ]]; then
  echo "Gebruik: scripts/search.sh \"zoekterm\""
  echo "Tip: run eerst scripts/extract-pdfs.sh voor PDF-inhoud."
  exit 1
fi

QUERY="$*"

cd "$ROOT_DIR"

rg -n --heading --color=never -S -i \
  --glob '!**/.git/**' \
  --glob '*.md' \
  --glob '*.html' \
  --glob '*.txt' \
  "$QUERY" \
  .
