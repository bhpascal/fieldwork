---
name: status
description: View or update the deliverable/milestone status table. Use when user says "fieldwork status", "check status", "what's the status", or wants a quick project overview.
argument-hint: "[update|full]"
---

# Fieldwork Status

Quick project status check. Reads the deliverable/milestone table from CLAUDE.md and displays it.

## Behavior by Argument

### No arguments — Quick view

1. Read the `.fieldwork` marker for project name and template
2. Read CLAUDE.md and extract the deliverable/milestone status table
3. Display it formatted, with the project name as header

Example output:

```
Fieldwork: FLI Regulation Phase 2 (consulting)

| # | Deliverable          | Folder              | Status                                    |
|---|----------------------|----------------------|-------------------------------------------|
| 1 | Federal omnibus bill | `01-federal-bill/`   | **v5 complete (2026-03-15).** Under review |
| 2 | State child safety   | `02-child-safety/`   | In progress                                |
| 3 | Drafting tool PoC    | `03-drafting-tool/`  | Draft complete                             |
```

### `update` — AI-assisted status refresh

1. Read the current status table
2. Check the actual state of deliverable folders (file dates, content, git history)
3. Propose status updates based on what's actually in the files
4. Present proposed changes to the user for approval before writing
5. Update CLAUDE.md with approved changes

### `full` — Comprehensive view

1. Display the status table (same as no-args)
2. Display recent entries from `.claude/fieldwork/session-log.md` (last 5 sessions)
3. Display recent git commits (`git log --oneline -10`)
4. Display current briefing from `.claude/fieldwork/briefing.md` if it exists
