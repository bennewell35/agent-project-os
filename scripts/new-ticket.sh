#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ID="${1:-}"
TITLE="${2:-}"
PRIORITY="${3:-medium}"

if [[ -z "$ID" || -z "$TITLE" ]]; then
  echo "Usage: $0 TICKET-XXX \"Title\" [critical|high|medium|low]"
  exit 1
fi

case "$PRIORITY" in
  critical|high|medium|low) ;;
  *)
    echo "Invalid priority: $PRIORITY"
    exit 1
    ;;
esac

if grep -Rql "^id: ${ID}$" "$ROOT/tickets" 2>/dev/null; then
  echo "Ticket id already exists: $ID"
  exit 1
fi

SLUG="$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-|-$//g')"
FILE="$ROOT/tickets/todo/${ID}-${SLUG}.md"
TODAY="$(date +%F)"

cat > "$FILE" <<EOF
---
id: $ID
title: $TITLE
status: todo
priority: $PRIORITY
owner: agent
created: $TODAY
updated: $TODAY
source: manual
source_id:
---

## Goal

Define the exact outcome before starting.

## Context

Add relevant details, links, files, and constraints.

## Acceptance Criteria

- [ ] The expected behavior is implemented.
- [ ] The change is validated with the listed verification steps.
- [ ] Risks and follow-up work are documented.

## Agent Instructions

Stay inside this ticket scope. Make the smallest safe change.

## Work Log

Append entries here. Do not rewrite history.

## Verification

- Command or manual check:
- Expected result:

## Risks

- None known.

## Next Actions

- None.
EOF

echo "$FILE"
