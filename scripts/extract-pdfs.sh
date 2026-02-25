#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="$ROOT_DIR/search-text"

mkdir -p "$OUTPUT_DIR"

mapfile -t pdf_files < <(
  find "$ROOT_DIR" -type f -name '*.pdf' \
    -not -path '*/.git/*' \
    -not -path '*/archive/invalid-captures/*' \
    | sort
)

if [[ ${#pdf_files[@]} -eq 0 ]]; then
  echo "Geen PDF-bestanden gevonden."
  exit 0
fi

count=0
skipped=0
for pdf in "${pdf_files[@]}"; do
  rel_path="${pdf#"$ROOT_DIR"/}"
  txt_path="$OUTPUT_DIR/${rel_path%.pdf}.txt"
  txt_dir="$(dirname "$txt_path")"
  mkdir -p "$txt_dir"

  mime_type="$(file -b --mime-type "$pdf" 2>/dev/null || echo "unknown")"
  if [[ "$mime_type" != "application/pdf" ]]; then
    skipped=$((skipped + 1))
    rm -f "$txt_path"
    echo "Overgeslagen (extensie .pdf maar mime $mime_type): $rel_path"
    continue
  fi

  if pdftotext -layout "$pdf" "$txt_path" >/dev/null 2>&1; then
    count=$((count + 1))
    echo "Geextraheerd: $rel_path -> ${txt_path#"$ROOT_DIR"/}"
  else
    skipped=$((skipped + 1))
    rm -f "$txt_path"
    echo "Overgeslagen (ongeldige PDF): $rel_path"
  fi
done

echo "Klaar. $count PDF-bestand(en) omgezet, $skipped overgeslagen."
