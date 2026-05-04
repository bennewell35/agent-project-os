# Deployment SOP

## Purpose

Keep deployment separate from implementation.

## Rules

- Do not deploy unless the ticket explicitly requires it or a human approves it.
- Confirm the target environment before running any deployment command.
- Prefer staging or dev proof before production.
- Record deploy commands and output summaries in the ticket Work Log.
- Keep rollback notes with the ticket.

## Minimum Gate

Before deployment:

- Ticket is in review or approved.
- Validation passes.
- Tests pass.
- Release notes are clear.
- Rollback path is known.
