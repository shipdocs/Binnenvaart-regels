#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCKFILE="$ROOT_DIR/catalog/sources.lock.tsv"

if [[ ! -f "$LOCKFILE" ]]; then
  echo "Lockfile ontbreekt. Draai eerst: scripts/build-sources-lock.sh"
  exit 1
fi

echo "Mogelijke duplicate broninhoud (zelfde sha256 in meerdere regels)"
echo

awk -F '\t' 'NR>1 && $9 != "-" {print $1"\t"$5"\t"$9}' "$LOCKFILE" \
  | sort -k3,3 \
  | awk -F '\t' '
      {
        hash=$3
        ids[hash]=ids[hash] sprintf("%s (%s); ", $1, $2)
        count[hash]++
      }
      END {
        dup=0
        for (h in count) {
          if (count[h] > 1) {
            dup++
            printf("- %s x%d\n  %s\n", h, count[h], ids[h])
          }
        }
        if (dup == 0) {
          print "Geen duplicates gevonden."
        }
      }
    '
