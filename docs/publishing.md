# Publishing Workflow

This project is ready to publish as a normal open-source GitHub repository.

## Local Git

```bash
git init -b main
git add .
git commit -m "Initial WorkRail"
```

## Create Remote

Create a public GitHub repo named:

```text
workrail
```

Then connect it:

```bash
git remote add origin git@github.com:<your-user>/workrail.git
git push -u origin main
```

## Suggested Description

```text
Agents on rails. Tickets in, reviewed work out.
```

## Suggested Topics

```text
ai-agents
workflow
ticketing
markdown
developer-tools
automation
local-first
```

## Launch Post Draft

```text
I built WorkRail: a GitHub-native execution layer for AI agents.

Markdown tickets define scope.
Folders define state.
Scripts move tickets through todo -> in-progress -> review -> done.
Validation blocks incomplete work.
Work logs make execution auditable.

No SaaS required. Works with Linear, Asana, Jira, GitHub Issues, or plain files.
```
