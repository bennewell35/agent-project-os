# Memory And Context Workflow

Agent Project OS works best when durable context and local evidence are both available.

## Durable Context

Use persistent memory or a project notebook for facts that should survive across sessions:

- Project names and repo locations
- Release rules
- Preferred branch and PR conventions
- Security boundaries
- Build and deployment constraints

## Local Evidence

Do not rely on memory for correctness. Agents should still read:

- The active ticket
- Relevant runbooks
- Current git state
- Local configuration files
- Recent logs and validation output

## Screen Context

Screen-aware tools are useful for UI state, but they are not a substitute for source-of-truth files. If the screen and repo disagree, inspect the repo and logs before acting.

## Recommended Habit

At the start of a work session:

```bash
./scripts/agent-status.sh
./scripts/validate.sh
git status --short
```

Then select exactly one ticket.
