#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CATALOG="$ROOT_DIR/catalog/regelingen.tsv"

if [[ ! -f "$CATALOG" ]]; then
  echo "Catalogus ontbreekt: $CATALOG"
  exit 1
fi

missing_files=0
not_complete=0

echo "Controle op basis van catalog/regelingen.tsv"
echo

while IFS=$'\t' read -r id juris naam afk bron path format volledigheid versie opmerking; do
  [[ "$id" == "id" ]] && continue

  full_path="$ROOT_DIR/$path"
  exists="ja"
  if [[ ! -f "$full_path" ]]; then
    exists="nee"
    missing_files=$((missing_files + 1))
  fi

  if [[ "$volledigheid" != "volledig" ]]; then
    not_complete=$((not_complete + 1))
  fi

  printf '%-10s | %-3s | %-10s | %s\n' "$id" "$exists" "$volledigheid" "$path"
done < "$CATALOG"

echo
echo "Samenvatting:"
echo "- Ontbrekende bestanden: $missing_files"
echo "- Niet-volledige sets : $not_complete"
