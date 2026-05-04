#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TICKETS="$ROOT/tickets"
AGENT_COMMAND="${AGENT_COMMAND:-}"
TICKET_ID=""
AUTO_REVIEW=1

usage() {
  cat <<'EOF'
Usage:
  ./scripts/run-agent.sh [--agent "command"] [--ticket TICKET-XXX] [--no-auto-review]

Behavior:
  1. Picks the next todo ticket by priority.
  2. Moves it to in-progress.
  3. Runs the supplied agent command with the ticket path as the final argument.
  4. Runs validation.
  5. Moves the ticket to review if all acceptance criteria are checked.

Environment:
  AGENT_COMMAND  Optional agent command if --agent is not supplied.
  AGENT_ROOT     Exposed to the agent command.
  AGENT_TICKET   Exposed to the agent command.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent)
      AGENT_COMMAND="${2:-}"
      shift 2
      ;;
    --ticket)
      TICKET_ID="${2:-}"
      shift 2
      ;;
    --no-auto-review)
      AUTO_REVIEW=0
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1"
      usage
      exit 1
      ;;
  esac
done

field() {
  local file="$1"
  local name="$2"
  sed -n "s/^${name}: //p" "$file" | head -1
}

find_ticket_by_id() {
  local id="$1"
  grep -rl "^id: ${id}$" "$TICKETS/todo" 2>/dev/null | head -1 || true
}

find_next_ticket() {
  local priority file
  for priority in critical high medium low; do
    file="$(grep -rl "^priority: ${priority}$" "$TICKETS/todo" 2>/dev/null | sort | head -1 || true)"
    if [[ -n "$file" ]]; then
      echo "$file"
      return
    fi
  done

  find "$TICKETS/todo" -maxdepth 1 -type f -name '*.md' | sort | head -1
}

append_log() {
  local file="$1"
  local action="$2"
  local outcome="$3"
  cat >> "$file" <<EOF

[${DATE_OVERRIDE:-$(date '+%Y-%m-%d %H:%M')}]

- Action taken: $action
- Reasoning: agent lifecycle execution.
- Files changed: see git diff.
- Outcome: $outcome
EOF
}

TODO_TICKET=""
if [[ -n "$TICKET_ID" ]]; then
  TODO_TICKET="$(find_ticket_by_id "$TICKET_ID")"
else
  TODO_TICKET="$(find_next_ticket)"
fi

if [[ -z "$TODO_TICKET" ]]; then
  echo "No todo tickets found."
  exit 0
fi

ACTIVE_ID="$(field "$TODO_TICKET" id)"
ACTIVE_TICKET="$("$ROOT/scripts/start-ticket.sh" "$ACTIVE_ID")"

echo "Started ticket: $ACTIVE_ID"
echo "Active ticket: $ACTIVE_TICKET"

if [[ -z "$AGENT_COMMAND" ]]; then
  append_log "$ACTIVE_TICKET" "selected ticket for manual agent execution" "waiting for external agent or human to execute the ticket."
  echo
  echo "No agent command supplied."
  echo "Open the active ticket in your agent, complete the work, then run:"
  echo "  ./scripts/validate.sh"
  echo "  ./scripts/review-ticket.sh $ACTIVE_ID"
  exit 0
fi

echo
echo "Running agent command: $AGENT_COMMAND"
set +e
AGENT_ROOT="$ROOT" AGENT_TICKET="$ACTIVE_TICKET" bash -lc "$AGENT_COMMAND \"\$AGENT_TICKET\""
AGENT_EXIT=$?
set -e

if [[ "$AGENT_EXIT" -ne 0 ]]; then
  append_log "$ACTIVE_TICKET" "agent command failed" "agent exited with status $AGENT_EXIT; ticket remains in-progress."
  echo "Agent command failed with exit code $AGENT_EXIT."
  exit "$AGENT_EXIT"
fi

append_log "$ACTIVE_TICKET" "agent command completed" "agent exited successfully."

"$ROOT/scripts/validate.sh"

if [[ "$AUTO_REVIEW" -eq 1 ]]; then
  if grep -q '^- \[ \]' "$ACTIVE_TICKET"; then
    echo "Ticket still has unchecked acceptance criteria; leaving in-progress."
    exit 0
  fi

  "$ROOT/scripts/review-ticket.sh" "$ACTIVE_ID"
  echo "Moved ticket to review: $ACTIVE_ID"
else
  echo "Auto-review disabled; ticket remains in-progress."
fi
