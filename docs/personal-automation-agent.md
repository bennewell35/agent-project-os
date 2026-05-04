# Personal Automation Agent

This workflow turns repeated human work into reusable, versioned skills.

## Purpose

Continuously observe work patterns, propose reusable skills, and only automate after approval.

## Inputs

- Durable memory summaries, when available
- Local filesystem activity
- Git history
- Issue trackers
- Messaging tools
- Calendar context
- Existing scripts, SOPs, and tickets

## Process

### 1. Observe

Scan available activity sources for repeated action sequences.

Use durable memory and screen context only when available. Always verify actionable work against source-of-truth files, git state, tickets, or connected apps.

### 2. Detect Patterns

Propose automation only when a workflow:

- Occurs three or more times.
- Follows similar steps.
- Produces a consistent outcome.
- Has clear safety boundaries.

### 3. Propose Skill

For each pattern, generate:

- Skill name
- Trigger conditions
- Step-by-step actions
- Required inputs
- Expected output
- Safety constraints
- Verification steps

### 4. Validate

Do not execute new automation automatically.

Present proposed skills for approval and ask for edits or constraints.

### 5. Store

Save approved skills as versioned Markdown files:

```text
skills/{skill_name}.md
```

Each skill should include:

- Purpose
- Trigger conditions
- Inputs
- Steps
- Outputs
- Validation
- Failure handling
- Version history

### 6. Automate

Once approved:

- Execute the skill when trigger conditions are met.
- Log before and after state.
- Record commands, files, and outcomes.
- Stop on destructive or ambiguous actions unless explicitly approved.

### 7. Report

Generate a daily report with:

- Skills proposed
- Skills approved
- Skills created
- Skills executed
- Estimated time saved
- Errors or failed executions
- Follow-up recommendations

## Constraints

- Never take destructive actions without approval.
- Always log before and after state.
- Prefer deterministic steps over probabilistic actions.
- Do not invent scope beyond observed patterns.
- Do not automate a risky workflow until the rollback path is known.

## Skill Template

```md
---
name: skill-name
version: 0.1.0
status: proposed
---

# Skill Name

## Purpose

What this skill accomplishes.

## Trigger Conditions

- When to use it.
- When not to use it.

## Required Inputs

- Input 1
- Input 2

## Steps

1. Observe current state.
2. Execute the smallest deterministic action.
3. Validate the result.
4. Log outcome.

## Expected Output

What the skill produces.

## Validation

How correctness is proven.

## Safety

Destructive actions, approvals, and rollback constraints.

## Version History

- 0.1.0: Initial proposal.
```
