# General

## Description

A minimal, adaptive template for any project-based knowledge work. Use when no other template fits — event planning, curriculum design, grant applications, policy analysis, or anything else that has goals and milestones but doesn't fit neatly into consulting, research, or writing.

## Required Questions

| Question | Key | Purpose |
|----------|-----|---------|
| What's this project called? | project_name | Names the .fieldwork marker and CLAUDE.md header |
| What are you trying to accomplish? (1-2 sentences) | project_goal | Shapes the CLAUDE.md overview and working context |
| What are the key milestones or deliverables? | milestones | Populates the status table — the cross-session source of truth |

## Optional Questions

| Question | Key | Ask When |
|----------|-----|----------|
| Is there a deadline? | deadline | Always offer |
| Any specific working style preferences? (e.g., "be concise", "push back on scope creep", "explain your reasoning") | working_style | Always offer |
| Should we set up git for version history? (Recommended — gives you undo and a session log for free) | git_init | Always offer, default yes |

## Document Ingestion

Not expected for general projects. If user provides a document, extract:
- Project name and goals
- Deliverables or milestones
- Timeline or deadlines
- Any constraints or requirements

## Directory Structure

```
project-root/
├── docs/
├── .claude/
│   ├── fieldwork/
│   ├── rules/fieldwork-active.md
│   └── skills/wrap-up/SKILL.md
├── .fieldwork
├── .gitignore
└── CLAUDE.md
```

Only `docs/` by default. Additional directories created as work naturally expands.

## CLAUDE.md Sections

1. **Project Overview** — Name, goal, deadline (if any)
2. **Milestones** — Status table with `| # | Milestone | Status |` header
3. **Key Files** — Directory map (starts minimal, updated by wrap-up)
4. **Working Style** — User's preferences or sensible defaults

## Wrap-Up Customization

- Sync milestone status table
- Commit with conventional prefix (`docs:`, `chore:`)
- Standard briefing generation

## .gitignore Additions

```
.DS_Store
```
