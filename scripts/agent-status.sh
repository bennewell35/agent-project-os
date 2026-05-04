#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TICKETS="$ROOT/tickets"

count_state() {
  local state="$1"
  find "$TICKETS/$state" -maxdepth 1 -type f -name '*.md' 2>/dev/null | wc -l | tr -d ' '
}

echo "Agent Project OS status"
echo "Root: $ROOT"
echo
printf "%-12s %s\n" "todo" "$(count_state todo)"
printf "%-12s %s\n" "in-progress" "$(count_state in-progress)"
printf "%-12s %s\n" "blocked" "$(count_state blocked)"
printf "%-12s %s\n" "review" "$(count_state review)"
printf "%-12s %s\n" "done" "$(count_state done)"

echo
echo "Next todo tickets:"
find "$TICKETS/todo" -maxdepth 1 -type f -name '*.md' 2>/dev/null | sort | head -10 | while read -r file; do
  id="$(sed -n 's/^id: //p' "$file" | head -1)"
  title="$(sed -n 's/^title: //p' "$file" | head -1)"
  priority="$(sed -n 's/^priority: //p' "$file" | head -1)"
  printf "- %s [%s] %s\n" "${id:-unknown}" "${priority:-unknown}" "${title:-untitled}"
done
