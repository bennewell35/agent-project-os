#!/usr/bin/env bash
set -euo pipefail

TICKET="${1:-}"
ROOT="${AGENT_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
TARGET="$ROOT/examples/demo-app/status.md"

if [[ -z "$TICKET" || ! -f "$TICKET" ]]; then
  echo "Usage: $0 /path/to/ticket.md"
  exit 1
fi

if [[ ! -f "$TARGET" ]]; then
  echo "Demo target missing: $TARGET"
  exit 1
fi

perl -0pi -e 's/Status: broken/Status: fixed/' "$TARGET"
perl -0pi -e 's/^- \[ \] /- [x] /mg' "$TICKET"
perl -0pi -e 's/^updated: .+$/updated: '"$(date +%F)"'/m' "$TICKET"

cat >> "$TICKET" <<EOF

[${DATE_OVERRIDE:-$(date '+%Y-%m-%d %H:%M')}]

- Action taken: updated the demo app status from broken to fixed.
- Reasoning: the ticket required a concrete file change and checked acceptance criteria.
- Files changed: examples/demo-app/status.md and this ticket.
- Outcome: demo work is ready for validation.
EOF

echo "Demo agent completed: $TARGET"
