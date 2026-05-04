---
id: TICKET-001
title: Fix login loading state
status: todo
priority: high
owner: agent
created: 2026-05-04
updated: 2026-05-04
source: manual
source_id:
---

## Goal

The login screen should show a clear loading state and recover if authentication fails.

## Context

Users can currently get stuck without feedback when authentication is slow.

## Acceptance Criteria

- [ ] Login shows a loading state while authentication is pending.
- [ ] Login returns to an actionable state after failure.
- [ ] The error copy is visible and specific enough for the user.

## Agent Instructions

Find the login screen, make the smallest UI state fix, and avoid changing auth semantics.

## Work Log

Append entries here. Do not rewrite history.

## Verification

- Manual check:
- Expected result:

## Risks

- Auth state bugs can accidentally hide valid sessions.

## Next Actions

- None.
