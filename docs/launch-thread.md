# Launch Thread

## Positioning

Agents on rails.
Tickets in, reviewed work out.

WorkRail is a GitHub-native execution layer where agents pick up work, execute it, validate it, and move it through a lifecycle.

## X Thread Draft

### Post 1

Agents on rails.
Tickets in, reviewed work out.

I built WorkRail: a GitHub-native execution layer where AI agents pick up work, execute it, validate it, and move it through a lifecycle.

### Post 2

No SaaS.
No dashboards.
No orchestration server.

Just:

- Markdown tickets
- Folder-based state
- Validation scripts
- Append-only logs

### Post 3

Most agent workflows fail because:

- scope is vague
- state is invisible
- validation is skipped
- work is not auditable

### Post 4

This fixes that with one rule:

Agents operate on files, not vibes.

Tickets are the unit of work.
Folders are the state machine.
Scripts are the transition functions.
Validation is the guardrail.

### Post 5

Demo:

An agent scans `tickets/todo`, starts a ticket, updates a file, runs validation, and moves the ticket to `review`.

Attach a 30-60 second video here.

### Post 6

Clone it and run it locally:

```bash
git clone https://github.com/bennewell35/workrail
cd workrail
./scripts/reset-demo.sh
./scripts/run-agent.sh --agent ./scripts/demo-agent.sh
```

### Post 7

This is not an agent framework.

It is a deterministic execution layer for real work.

Repo:
https://github.com/bennewell35/workrail

## Demo Recording Checklist

1. Start with the repo in a clean state.
2. Show `tickets/todo/TICKET-001-fix-demo-status.md`.
3. Show `examples/demo-app/status.md` with `Status: broken`.
4. Run:

```bash
./scripts/run-agent.sh --agent ./scripts/demo-agent.sh
```

5. Show `Validation passed`.
6. Show the ticket in `tickets/review`.
7. Show `examples/demo-app/status.md` with `Status: fixed`.
8. End on the GitHub repo URL.
