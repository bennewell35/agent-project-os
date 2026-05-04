#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TICKETS="$ROOT/tickets"
FAILURES=0
TMP_IDS="$(mktemp)"
trap 'rm -f "$TMP_IDS"' EXIT

fail() {
  echo "FAIL: $*"
  FAILURES=$((FAILURES + 1))
}

field() {
  local file="$1"
  local name="$2"
  sed -n "s/^${name}: //p" "$file" | head -1
}

validate_ticket() {
  local file="$1"
  local folder status id title priority owner created updated
  folder="$(basename "$(dirname "$file")")"
  status="$(field "$file" status)"
  id="$(field "$file" id)"
  title="$(field "$file" title)"
  priority="$(field "$file" priority)"
  owner="$(field "$file" owner)"
  created="$(field "$file" created)"
  updated="$(field "$file" updated)"

  [[ -n "$id" ]] || fail "$file missing id"
  [[ -n "$title" ]] || fail "$file missing title"
  [[ -n "$status" ]] || fail "$file missing status"
  [[ -n "$priority" ]] || fail "$file missing priority"
  [[ -n "$owner" ]] || fail "$file missing owner"
  [[ -n "$created" ]] || fail "$file missing created"
  [[ -n "$updated" ]] || fail "$file missing updated"

  if [[ -n "$id" ]]; then
    echo "$id" >> "$TMP_IDS"
  fi

  if [[ -n "$status" && "$status" != "$folder" ]]; then
    fail "$file status '$status' does not match folder '$folder'"
  fi

  grep -q '^---$' "$file" || fail "$file missing frontmatter delimiter"
  grep -q '^## Goal$' "$file" || fail "$file missing Goal section"
  grep -q '^## Context$' "$file" || fail "$file missing Context section"
  grep -q '^## Acceptance Criteria$' "$file" || fail "$file missing Acceptance Criteria section"
  grep -q '^- \[[ xX]\]' "$file" || fail "$file missing checkbox acceptance criteria"
  grep -q '^## Work Log$' "$file" || fail "$file missing Work Log section"
  grep -q '^## Verification$' "$file" || fail "$file missing Verification section"
  grep -q '^## Risks$' "$file" || fail "$file missing Risks section"

  if [[ "$folder" == "review" || "$folder" == "done" ]]; then
    if grep -q '^- \[ \]' "$file"; then
      fail "$file has unchecked acceptance criteria but is in $folder"
    fi
  fi
}

while IFS= read -r file; do
  validate_ticket "$file"
done < <(find "$TICKETS" -type f -name '*.md' | sort)

if [[ -s "$TMP_IDS" ]]; then
  while IFS= read -r duplicate; do
    fail "duplicate ticket id '$duplicate'"
  done < <(sort "$TMP_IDS" | uniq -d)
fi

if [[ "$FAILURES" -gt 0 ]]; then
  echo
  echo "Validation failed with $FAILURES issue(s)."
  exit 1
fi

echo "Validation passed."
