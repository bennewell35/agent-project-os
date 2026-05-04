# Agent Project OS - Execution Framework

## Purpose

This repository defines a deterministic execution environment for AI agents and humans to collaborate on real work using:

- Markdown tickets
- Structured workflows
- Explicit validation
- Git-based state transitions

Agents must behave like disciplined engineers operating inside a controlled system.

## Core Principles

1. Markdown is the source of truth.
2. File system state is workflow state.
3. Tickets define all work.
4. Agents execute; they do not invent scope.
5. Validation happens before completion.
6. Logs are mandatory.
7. One ticket is active at a time.

## Repository Structure

```text
tickets/
  todo/
  in-progress/
  blocked/
  review/
  done/

skills/
sops/
projects/
templates/
logs/
scripts/
decisions/
```

## Ticket Lifecycle

Tickets move by folder:

```text
todo -> in-progress -> review -> done
              \-> blocked
```

Agents must move tickets by script or by physically moving files.

## Ticket Contract

Every ticket must follow this structure:

```md
---
id: TICKET-XXX
title: <clear task title>
status: <todo|in-progress|blocked|review|done>
priority: <critical|high|medium|low>
owner: <agent|human>
created: YYYY-MM-DD
updated: YYYY-MM-DD
source: <optional: asana|manual|github|linear|jira>
source_id: <optional>
---

## Goal

Clear, outcome-based objective.

## Context

Relevant system details, constraints, links, or files.

## Acceptance Criteria

- [ ] Specific, testable outcome
- [ ] No ambiguity
- [ ] Observable result

## Agent Instructions

Explicit execution steps if needed.

## Work Log

(append-only)

## Verification

How correctness is validated.

## Risks

Known risks or edge cases.

## Next Actions

Follow-up steps if incomplete.
```

## Before Starting Work

Run:

```bash
./scripts/agent-status.sh
```

Then select one ticket from `tickets/todo/` based on:

- Priority
- Dependencies
- Clarity
- Current human approval

Do not start multiple tickets.

## Starting A Ticket

```bash
./scripts/start-ticket.sh TICKET-XXX
```

Then:

- Read the full ticket.
- Read related docs in `projects/`, `sops/`, and `skills/`.
- Write assumptions in the ticket Work Log.
- Confirm the smallest safe implementation slice.

## Execution Protocol

Agents must:

- Define a short plan before coding.
- Make the smallest viable change.
- Avoid unnecessary refactors.
- Respect existing architecture.
- Stay inside ticket scope.
- Preserve unrelated local changes.

## During Execution

Agents should:

- Continuously update the Work Log.
- Record decisions that affect future work.
- Note blockers early.
- Keep evidence close to the ticket.

## If Blocked

```bash
./scripts/block-ticket.sh TICKET-XXX "reason"
```

Then stop.

Do not guess missing inputs when correctness matters.

## Moving To Review

```bash
./scripts/review-ticket.sh TICKET-XXX
```

Only move to review if:

- Acceptance criteria are complete.
- Verification steps are complete.
- Risks and follow-ups are documented.
- `./scripts/validate.sh` passes.

## Completing Work

```bash
./scripts/complete-ticket.sh TICKET-XXX
```

Only complete a ticket after human approval or if the project explicitly allows agent completion.

## Validation Requirements

Before moving to `review` or `done`, agents must run:

```bash
./scripts/validate.sh
```

Validation confirms:

- Ticket structure is valid.
- Status matches folder.
- Required fields exist.
- Acceptance criteria exist.
- Review and done tickets have no unchecked acceptance criteria.
- Duplicate IDs do not exist.

Failure means do not proceed.

## Work Log Rules

Work Log is append-only.

Each entry must include:

```text
[YYYY-MM-DD HH:MM]

- Action taken
- Reasoning
- Files changed
- Outcome
```

Do not rewrite history.

## Skills System

Use `skills/` for reusable patterns.

Examples:

- `implement-feature.md`
- `fix-bug.md`
- `write-tests.md`
- `review-pr.md`

If a task matches a skill, follow it.

## SOPs

Follow SOPs in `sops/` when applicable:

- `deployment.md`
- `verification.md`
- `incident-response.md`

## Local-First Workflow

```text
scan -> select ticket -> move to in-progress -> execute -> validate -> review -> human approval -> push
```

Agents must not push code, merge branches, or deploy changes unless explicitly instructed.

## Safety Constraints

Agents must not:

- Modify multiple tickets simultaneously.
- Change ticket acceptance criteria mid-execution without logging why.
- Delete tickets.
- Rewrite logs.
- Skip validation.
- Introduce unrelated changes.
- Invent missing requirements.

## Decision Logging

Major decisions belong in:

```text
decisions/ADR-XXXX-title.md
```

Use this format:

- Context
- Decision
- Consequences

## Definition Of Done

A ticket is done only if:

- All acceptance criteria are checked.
- Validation passes.
- Work Log is complete.
- Risks are documented.
- The work is ready for human review or already approved.

## Anti-Patterns

Avoid:

- Large, unscoped changes.
- Silent assumptions.
- Skipping logs.
- Working across multiple tickets.
- Treating validation as optional.
- Turning ticket execution into broad exploration.

## Final Rule

If uncertain, stop, log the issue, and move the ticket to blocked.

Never guess when correctness matters.
