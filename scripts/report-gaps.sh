#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCKFILE="$ROOT_DIR/catalog/sources.lock.tsv"

if [[ ! -f "$LOCKFILE" ]]; then
  echo "Lockfile ontbreekt. Draai eerst: scripts/build-sources-lock.sh"
  exit 1
fi

echo "Gaps op basis van catalog/sources.lock.tsv"
echo

printf '%-10s | %-11s | %-6s | %-12s | %s\n' "ID" "Volledigheid" "Bestand" "FormatMatch" "Pad"
printf '%s\n' "--------------------------------------------------------------------------"

total=0
needs_work=0
while IFS=$'\t' read -r id checked source_url url_check file_path file_exists file_mime file_bytes file_sha256 declared_format format_match volledigheid status; do
  [[ "$id" == "id" ]] && continue
  total=$((total + 1))

  if [[ "$status" == "needs_work" ]]; then
    needs_work=$((needs_work + 1))
    printf '%-10s | %-11s | %-6s | %-12s | %s\n' "$id" "$volledigheid" "$file_exists" "$format_match" "$file_path"
  fi
done < "$LOCKFILE"

echo
echo "Samenvatting:"
echo "- Totaal regels    : $total"
echo "- Needs work       : $needs_work"
