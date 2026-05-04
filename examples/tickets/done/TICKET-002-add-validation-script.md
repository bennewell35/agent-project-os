---
id: TICKET-002
title: Add validation script
status: done
priority: high
owner: agent
created: 2026-05-04
updated: 2026-05-04
source: manual
source_id:
---

## Goal

Add a script that blocks malformed tickets from moving through the workflow.

## Context

The workflow needs a reliable gate before review and done.

## Acceptance Criteria

- [x] Validation checks required frontmatter.
- [x] Validation checks status-folder consistency.
- [x] Validation fails on unchecked acceptance criteria in review or done.

## Agent Instructions

Keep the script shell-based and dependency-free.

## Work Log

[2026-05-04 04:00]

- Action taken: added validation script.
- Reasoning: ticket quality needs an automated gate.
- Files changed: scripts/validate.sh.
- Outcome: validation is available locally.

## Verification

- Command: `./scripts/validate.sh`
- Expected result: validation passes for valid tickets and fails invalid tickets.

## Risks

- Shell parsing is intentionally simple and expects the ticket contract format.

## Next Actions

- None.
