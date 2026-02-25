#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CATALOG="$ROOT_DIR/catalog/regelingen.tsv"
LOCKFILE="$ROOT_DIR/catalog/sources.lock.tsv"
ONLINE=0

if [[ "${1:-}" == "--online" ]]; then
  ONLINE=1
fi

if [[ ! -f "$CATALOG" ]]; then
  echo "Catalogus ontbreekt: $CATALOG"
  exit 1
fi

now_utc="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

{
  printf 'id\tchecked_at_utc\tsource_url\turl_check\tfile_path\tfile_exists\tfile_mime\tfile_bytes\tfile_sha256\tdeclared_format\tformat_match\tvolledigheid\tstatus\n'

  while IFS=$'\t' read -r id juris naam afk bron_url local_path format volledigheid versie opmerking; do
    [[ "$id" == "id" ]] && continue

    full_path="$ROOT_DIR/$local_path"
    file_exists="no"
    file_mime="-"
    file_bytes="0"
    file_sha256="-"

    if [[ -f "$full_path" ]]; then
      file_exists="yes"
      file_mime="$(file -b --mime-type "$full_path" 2>/dev/null || echo '-')"
      file_bytes="$(wc -c < "$full_path" | tr -d '[:space:]')"
      file_sha256="$(sha256sum "$full_path" | awk '{print $1}')"
    fi

    format_match="unknown"
    if [[ "$file_exists" == "yes" ]]; then
      case "$format" in
        md)
          [[ "$file_mime" == text/* ]] && format_match="yes" || format_match="no"
          ;;
        html)
          [[ "$file_mime" == "text/html" ]] && format_match="yes" || format_match="no"
          ;;
        pdf)
          [[ "$file_mime" == "application/pdf" ]] && format_match="yes" || format_match="no"
          ;;
        *)
          format_match="unknown"
          ;;
      esac
    fi

    url_check="skipped"
    if [[ "$ONLINE" -eq 1 ]]; then
      if [[ -n "$bron_url" && "$bron_url" != "-" ]]; then
        http_code="$(curl -L -sS -o /dev/null -w '%{http_code}' --max-time 20 "$bron_url" 2>/dev/null || true)"
        if [[ "$http_code" =~ ^[0-9]{3}$ ]]; then
          if [[ "$http_code" == "000" ]]; then
            url_check="curl_error"
          elif [[ "$http_code" -ge 200 && "$http_code" -lt 400 ]]; then
            url_check="ok"
          else
            url_check="http_$http_code"
          fi
        else
          url_check="curl_error"
        fi
      else
        url_check="missing_url"
      fi
    fi

    status="needs_work"
    if [[ "$file_exists" == "yes" && "$volledigheid" == "volledig" && "$format_match" != "no" ]]; then
      status="ready"
    fi

    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
      "$id" "$now_utc" "$bron_url" "$url_check" "$local_path" "$file_exists" "$file_mime" "$file_bytes" "$file_sha256" "$format" "$format_match" "$volledigheid" "$status"
  done < "$CATALOG"
} > "$LOCKFILE"

echo "Lockfile geschreven: ${LOCKFILE#"$ROOT_DIR"/}"
if [[ "$ONLINE" -eq 1 ]]; then
  echo "URL-checks: ingeschakeld"
else
  echo "URL-checks: overgeslagen (gebruik --online om te controleren)"
fi
