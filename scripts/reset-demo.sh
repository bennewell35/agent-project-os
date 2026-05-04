#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ID="TICKET-001"
TARGET="$ROOT/examples/demo-app/status.md"
DEST="$ROOT/tickets/todo/TICKET-001-fix-demo-status.md"

FOUND="$(grep -rl "^id: ${ID}$" "$ROOT/tickets" 2>/dev/null | head -1 || true)"
if [[ -n "$FOUND" && "$FOUND" != "$DEST" ]]; then
  mv "$FOUND" "$DEST"
fi

cat > "$TARGET" <<'EOF'
# Demo App Status

Status: broken

The demo ticket asks an agent to change this file to `Status: fixed`.
EOF

perl -0pi -e 's/^status: .+$/status: todo/m; s/^updated: .+$/updated: '"$(date +%F)"'/m; s/^- \[x\] /- [ ] /mg' "$DEST"

awk '
  BEGIN { keep = 1 }
  /^\[[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}\]$/ { keep = 0 }
  keep { print }
' "$DEST" > "$DEST.tmp"
mv "$DEST.tmp" "$DEST"

echo "Demo reset."
