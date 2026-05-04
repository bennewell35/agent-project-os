# Linear Import Workflow

Use this repo as the execution layer and Linear as the stakeholder-facing tracker.

## Recommended Mapping

| Markdown Field | Linear Field |
| --- | --- |
| `id` | External reference or issue identifier |
| `title` | Issue title |
| `priority` | Priority |
| `status` | Workflow state |
| `source_id` | Source ticket, Asana task, Jira issue, or GitHub issue |
| `Goal` | Description |
| `Acceptance Criteria` | Description checklist |
| `Work Log` | Comments or linked execution log |

## Workflow

1. Create or import issues in Linear.
2. Keep the Markdown ticket as the executable source of truth.
3. Put the Linear issue URL in `source_id`.
4. Move the Markdown ticket through local folders as work progresses.
5. Copy review notes or final proof back to Linear.

## CSV Import Shape

```csv
id,title,status,priority,owner,source,source_id,goal,acceptance_criteria,verification
TICKET-001,Fix login loading state,todo,high,agent,manual,,The login screen should not hang.,AC text,Verification text
```

## Rule

External trackers can show progress. The local ticket controls execution.
