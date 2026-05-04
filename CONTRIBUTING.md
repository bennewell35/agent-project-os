# Contributing To WorkRail

WorkRail should stay small, deterministic, and easy to understand in under five minutes.

## What Belongs

- Better ticket lifecycle scripts.
- Better validation checks.
- Better demo examples.
- Docs that help people adopt the workflow quickly.
- Integrations that remain optional and local-first.

## What Does Not Belong

- Hosted service assumptions.
- Required cloud dependencies.
- Hidden state outside the repo.
- Large agent framework abstractions.
- Automations that mutate user systems without an explicit command.

## Development Flow

1. Create a ticket in `tickets/todo`.
2. Start the ticket with `./scripts/start-ticket.sh`.
3. Make the smallest safe change.
4. Run `./scripts/validate.sh`.
5. Move the ticket to review.

## Validation

Before opening a pull request:

```bash
./scripts/reset-demo.sh
./scripts/run-agent.sh --agent ./scripts/demo-agent.sh
./scripts/reset-demo.sh
./scripts/validate.sh
```

The repo should end with one todo demo ticket and a clean validation pass.

## Design Principle

Prefer boring shell scripts and plain Markdown over clever abstractions.
