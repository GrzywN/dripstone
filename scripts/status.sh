#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[[ -f "$PIPELINE" ]] || exit 0

total=0
complete=0
next_id=""
current_stage=""

echo "[dripstone] Product definition status"
while IFS=$'\t' read -r stage id path title; do
  [[ "$stage" == "stage" ]] && continue
  file="$ROOT/$path"
  status="missing"
  [[ -f "$file" ]] && status="$(meta_value "$file" doc-status || echo unknown)"
  pending=0
  [[ -f "$file" ]] && pending="$(count_fixed 'data-kind="assumption"' "$file")"
  if [[ "$stage" != "$current_stage" ]]; then
    echo "Stage $stage"
    current_stage="$stage"
  fi
  note=""
  [[ "$pending" != "0" ]] && note=" ($pending pending assumptions)"
  echo "  $status  $id$note"
  total=$((total + 1))
  if [[ "$status" == "complete" ]]; then
    complete=$((complete + 1))
  elif [[ -z "$next_id" ]]; then
    next_id="$id"
  fi
done < "$PIPELINE"

echo "$complete of $total documents complete."
if [[ -n "$next_id" ]]; then
  if grep -q -F '{{PRODUCT}}' "$ROOT/PRODUCT.md" 2>/dev/null; then
    echo "Next: run the kickoff skill."
  else
    echo "Next: run the drip skill for '$next_id'."
  fi
else
  product="$(grep -m1 -F 'product: ' "$ROOT/PRODUCT.md" || true)"
  product="${product#product: }"
  unconfirmed=""
  for id in values culture; do
    journal="$ROOT/.agents/sessions/$id.md"
    if [[ ! -f "$journal" ]] || ! grep -q -F "Confirmed for product: $product." "$journal"; then
      [[ -z "$unconfirmed" ]] && unconfirmed="$id"
    fi
  done
  if [[ -n "$unconfirmed" ]]; then
    echo "Next: run the drip skill for '$unconfirmed' to confirm the inherited company documents for $product."
  else
    echo "Stages 1 to 3 are complete. Run the doc-review skill for the stage gates."
  fi
fi
exit 0
