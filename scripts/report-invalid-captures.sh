#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT_DIR"

echo "Mogelijke foutpagina-captures"
echo

# Detecteer typische error/challenge markers in opgeslagen bronbestanden.
rg -n -l \
  -g '*.html' -g '*.pdf' \
  -g '!archive/invalid-captures/**' \
  '__next_error__|NEXT_HTTP_ERROR_FALLBACK|Just a moment|Enable JavaScript and cookies to continue|cf_chl_opt' \
  . \
  | sed 's#^./##' \
  || true
