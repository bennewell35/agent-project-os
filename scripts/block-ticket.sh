#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ID="${1:-}"
REASON="${2:-}"

if [[ -z "$ID" || -z "$REASON" ]]; then
  echo "Usage: $0 TICKET-XXX \"reason\""
  exit 1
fi

FILE="$(grep -rl "^id: ${ID}$" "$ROOT/tickets" 2>/dev/null | head -1 || true)"
if [[ -z "$FILE" ]]; then
  echo "Ticket $ID not found."
  exit 1
fi

DEST="$ROOT/tickets/blocked/$(basename "$FILE")"
mv "$FILE" "$DEST"
perl -0pi -e 's/^status: .+$/status: blocked/m; s/^updated: .+$/updated: '"$(date +%F)"'/m' "$DEST"

cat >> "$DEST" <<EOF

[${DATE_OVERRIDE:-$(date '+%Y-%m-%d %H:%M')}]

- Action taken: moved ticket to blocked.
- Reasoning: $REASON
- Files changed: $(basename "$DEST")
- Outcome: work stopped until blocker is resolved.
EOF

echo "$DEST"
