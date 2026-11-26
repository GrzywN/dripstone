#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

failures=0
fail() {
  echo "FAIL  $1"
  failures=$((failures + 1))
}

index="$ROOT/product/index.html"
[[ -f "$index" ]] || fail "product/index.html is missing"

while IFS=$'\t' read -r stage id path title; do
  [[ "$stage" == "stage" ]] && continue
  file="$ROOT/$path"
  if [[ ! -f "$file" ]]; then
    fail "$path is listed in .agents/pipeline.tsv but does not exist"
    continue
  fi

  doc_id="$(meta_value "$file" doc-id || true)"
  [[ "$doc_id" == "$id" ]] || fail "$path: doc-id is '$doc_id', expected '$id'"

  status="$(meta_value "$file" doc-status || true)"
  known=0
  for s in $STATUSES; do
    [[ "$status" == "$s" ]] && known=1
  done
  [[ "$known" == "1" ]] || { fail "$path: doc-status '$status' is not one of: $STATUSES"; continue; }

  version="$(meta_value "$file" doc-version || true)"
  [[ -n "$version" ]] || fail "$path: doc-version is missing"

  if [[ -f "$index" ]] && ! grep -q -F "data-doc=\"$id\" data-status=\"$status\"" "$index"; then
    fail "product/index.html does not show '$id' as '$status'"
  fi

  if [[ "$status" == "complete" ]]; then
    pending="$(count_fixed 'data-kind="assumption"' "$file")"
    [[ "$pending" == "0" ]] || fail "$path: complete but has $pending pending assumptions"
    for s in empty draft; do
      open="$(count_fixed "data-status=\"$s\"" "$file")"
      [[ "$open" == "0" ]] || fail "$path: complete but has $open sections marked $s"
    done
  fi

  if [[ "$status" == "empty" ]]; then
    for s in draft complete; do
      filled="$(count_fixed "data-status=\"$s\"" "$file")"
      [[ "$filled" == "0" ]] || fail "$path: empty but has $filled sections marked $s"
    done
  fi

  [[ -f "$ROOT/.agents/skills/drip/recipes/$id.md" ]] || fail "recipe for '$id' is missing"
done < "$PIPELINE"

vision="$ROOT/product/vision.html"
if [[ -f "$vision" ]]; then
  v="$(meta_value "$vision" doc-version || true)"
  s="$(meta_value "$vision" doc-status || true)"
  grep -q -F "source: product/vision.html v$v" "$ROOT/VISION.md" || fail "VISION.md is not in sync with product/vision.html v$v"
  grep -q -F "status: $s" "$ROOT/VISION.md" || fail "VISION.md status differs from product/vision.html ($s)"
fi

if [[ "$failures" == "0" ]]; then
  echo "ok    documents, index and digests are consistent"
  exit 0
fi
echo "$failures problem(s) found."
exit 1
