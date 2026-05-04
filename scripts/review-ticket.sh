#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ID="${1:-}"

if [[ -z "$ID" ]]; then
  echo "Usage: $0 TICKET-XXX"
  exit 1
fi

FILE="$(grep -rl "^id: ${ID}$" "$ROOT/tickets/in-progress" 2>/dev/null | head -1 || true)"
if [[ -z "$FILE" ]]; then
  echo "Ticket $ID not found in tickets/in-progress."
  exit 1
fi

if grep -q '^- \[ \]' "$FILE"; then
  echo "Ticket $ID still has unchecked acceptance criteria."
  exit 1
fi

"$ROOT/scripts/validate.sh"

DEST="$ROOT/tickets/review/$(basename "$FILE")"
mv "$FILE" "$DEST"
perl -0pi -e 's/^status: .+$/status: review/m; s/^updated: .+$/updated: '"$(date +%F)"'/m' "$DEST"

cat >> "$DEST" <<EOF

[${DATE_OVERRIDE:-$(date '+%Y-%m-%d %H:%M')}]

- Action taken: moved ticket to review.
- Reasoning: acceptance criteria and validation passed.
- Files changed: $(basename "$DEST")
- Outcome: ready for human review.
EOF

echo "$DEST"
