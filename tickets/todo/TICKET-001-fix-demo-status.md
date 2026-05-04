---
id: TICKET-001
title: Fix demo app status
status: todo
priority: high
owner: agent
created: 2026-05-04
updated: 2026-05-04
source: demo
source_id:
---

## Goal

Update the demo app status from broken to fixed.

## Context

The target file is `examples/demo-app/status.md`. This ticket exists so new users can watch a complete ticket lifecycle in under one minute.

## Acceptance Criteria

- [ ] `examples/demo-app/status.md` says `Status: fixed`.
- [ ] This ticket's acceptance criteria are checked after the change.
- [ ] The Work Log records the action and outcome.

## Agent Instructions

Only update the demo target file and this ticket.

## Work Log

Append entries here. Do not rewrite history.

## Verification

- Command: `./scripts/run-agent.sh --agent ./scripts/demo-agent.sh`
- Expected result: this ticket moves to `tickets/review` and the demo app status is fixed.

## Risks

- None. This is a self-contained demo.

## Next Actions

- Reset with `./scripts/reset-demo.sh` if you want to replay the demo.


