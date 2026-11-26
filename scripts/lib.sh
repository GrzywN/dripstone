#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PIPELINE="$ROOT/.agents/pipeline.tsv"
STATUSES="empty draft complete"

meta_value() {
  local file="$1" name="$2" line value
  line="$(grep -m1 -F "<meta name=\"$name\" content=\"" "$file" || true)"
  [[ -n "$line" ]] || return 1
  value="${line#*content=\"}"
  printf '%s' "${value%%\"*}"
}

count_fixed() {
  local needle="$1" file="$2" n
  n="$(grep -c -F "$needle" "$file" || true)"
  printf '%s' "${n:-0}"
}
