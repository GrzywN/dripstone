#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

failures=0
ok() { echo "ok    $1"; }
fail() {
  echo "FAIL  $1"
  failures=$((failures + 1))
}

for tool in git make bash; do
  if command -v "$tool" >/dev/null 2>&1; then ok "$tool is installed"; else fail "$tool is not installed"; fi
done

if git -C "$ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  ok "git repository"
else
  fail "not a git repository. Run: git init"
fi

for dir in "$ROOT"/.agents/skills/*/; do
  name="$(basename "$dir")"
  [[ -f "$dir/SKILL.md" ]] || fail "skill '$name' has no SKILL.md"
  link="$ROOT/.claude/skills/$name"
  if [[ -L "$link" && -f "$link/SKILL.md" ]]; then
    ok "skill '$name' is linked into .claude/skills"
  elif [[ -e "$link" && ! -L "$link" ]]; then
    fail ".claude/skills/$name is a copy, not a symlink. On Windows enable symlinks: git config core.symlinks true, then check out again"
  else
    fail ".claude/skills/$name is missing or broken. Run: ln -s ../../.agents/skills/$name .claude/skills/$name"
  fi
done

for link in "$ROOT"/.claude/skills/*; do
  [[ -e "$link" || -L "$link" ]] || continue
  name="$(basename "$link")"
  [[ -d "$ROOT/.agents/skills/$name" ]] || fail ".claude/skills/$name has no source in .agents/skills"
done

while IFS=$'\t' read -r stage id path title; do
  [[ "$stage" == "stage" ]] && continue
  [[ -f "$ROOT/$path" ]] || fail "$path is missing"
  [[ -f "$ROOT/.agents/skills/drip/recipes/$id.md" ]] || fail "recipe '$id' is missing"
done < "$PIPELINE"

if grep -q -F '{{PRODUCT}}' "$ROOT/PRODUCT.md"; then
  echo "note  kickoff has not run yet"
fi

if [[ "$failures" == "0" ]]; then
  echo "All checks passed."
  exit 0
fi
echo "$failures problem(s) found."
exit 1
