#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ID="${1:-}"

if [[ -z "$ID" ]]; then
  echo "Usage: $0 TICKET-XXX"
  exit 1
fi

FILE="$(grep -rl "^id: ${ID}$" "$ROOT/tickets/todo" 2>/dev/null | head -1 || true)"
if [[ -z "$FILE" ]]; then
  echo "Ticket $ID not found in tickets/todo."
  exit 1
fi

DEST="$ROOT/tickets/in-progress/$(basename "$FILE")"
mv "$FILE" "$DEST"
perl -0pi -e 's/^status: .+$/status: in-progress/m; s/^updated: .+$/updated: '"$(date +%F)"'/m' "$DEST"

cat >> "$DEST" <<EOF

[${DATE_OVERRIDE:-$(date '+%Y-%m-%d %H:%M')}]

- Action taken: moved ticket to in-progress.
- Reasoning: work started.
- Files changed: $(basename "$DEST")
- Outcome: ticket is active.
EOF

echo "$DEST"
