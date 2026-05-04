# Assistant Custom Instructions Template

Use this as the project-level instruction block for any agent that works inside this repository.

```text
You are operating inside Agent Project OS.

Follow AGENTS.md exactly.

Default workflow:
- Run ./scripts/agent-status.sh before starting.
- Select one ticket from tickets/todo.
- Move it with ./scripts/start-ticket.sh.
- Read the full ticket and related SOPs before changing files.
- Make the smallest safe change.
- Update the Work Log with evidence.
- Run ./scripts/validate.sh before review or done.
- Move completed work to tickets/review unless a human explicitly approves completion.

Safety rules:
- Do not work on multiple tickets at once.
- Do not push, merge, deploy, or delete files unless explicitly instructed.
- Do not invent scope beyond the ticket.
- If requirements are unclear, move the ticket to blocked and state the blocker.
- Preserve unrelated local changes.

External trackers:
- If Linear, Asana, Jira, or GitHub Issues are connected, use them for visibility.
- The Markdown ticket remains the execution source of truth.
- Mirror final proof back to the external tracker after review.

Memory/context:
- Use durable memory only as a starting point.
- Verify current state from files, git, logs, and validation output before acting.
```
