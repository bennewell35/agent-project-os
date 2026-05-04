# Agent Project OS

A local-first ticket workflow for humans and AI agents.

This project turns a repo into a small operating system for execution:

- Markdown tickets define scope.
- Folders define state.
- Scripts move work through the lifecycle.
- Validation blocks incomplete work.
- Logs make progress auditable.

It is intentionally simple. No hosted app is required, and it can coexist with Linear, Asana, Jira, GitHub Issues, or any other tracker.

## Why This Exists

Most agent workflows fail for predictable reasons: unclear scope, invisible assumptions, skipped validation, and untracked state. Agent Project OS fixes that with a deterministic file-system workflow.

Agents do not invent work. They select one ticket, execute the smallest safe slice, validate it, and move it to review.

## Quick Start

```bash
git clone <your-repo-url>
cd agent-project-os
./scripts/agent-status.sh
./scripts/new-ticket.sh TICKET-001 "Fix login loading state" high
./scripts/start-ticket.sh TICKET-001
```

After implementing the work:

```bash
./scripts/validate.sh
./scripts/review-ticket.sh TICKET-001
```

## Folder Model

```text
tickets/
  todo/
  in-progress/
  blocked/
  review/
  done/

templates/
scripts/
docs/
sops/
skills/
logs/
decisions/
examples/
```

Ticket state is the folder the file lives in. The `status` field in frontmatter must match the folder.

## Ticket Lifecycle

```mermaid
flowchart LR
  A["todo"] --> B["in-progress"]
  B --> C["review"]
  C --> D["done"]
  B --> E["blocked"]
  E --> B
```

## Core Commands

```bash
./scripts/agent-status.sh
./scripts/new-ticket.sh TICKET-001 "Title" high
./scripts/start-ticket.sh TICKET-001
./scripts/block-ticket.sh TICKET-001 "Missing API credentials"
./scripts/review-ticket.sh TICKET-001
./scripts/complete-ticket.sh TICKET-001
./scripts/validate.sh
```

## Operating Rules

- Work one ticket at a time.
- Make the smallest viable change.
- Keep work logs append-only.
- Move tickets by script or by physically moving files.
- Do not push, merge, deploy, or rewrite ticket history unless the human explicitly approves.
- If requirements are unclear, block the ticket instead of guessing.

## Integrations

This repo is tracker-neutral.

- Use `docs/linear-import.md` to map Markdown tickets to Linear.
- Use `docs/personal-automation-agent.md` to convert repeated workflows into approved, versioned skills.
- Use source links in ticket frontmatter to connect Asana, Jira, GitHub Issues, or docs.
- Keep this repo as the durable execution layer even when the external tracker is the stakeholder-facing layer.

## What To Share

This project is useful as a public template because it is small enough to understand in one sitting and strict enough to run real work.

Suggested launch angle:

> I built a local-first ticket workflow for AI agents: Markdown tickets, folder-based state, validation scripts, and append-only work logs. No SaaS required. Agents get deterministic work instead of vague prompts.

## License

MIT.
