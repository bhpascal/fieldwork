# Consulting

## Description

For client engagements with contracts, SOWs, or defined deliverables. Scaffolds a deliverable-centric project structure with version control discipline, confidentiality awareness, and professional working norms. Optimized for multi-session engagements where continuity and accountability matter.

## Required Questions

| Question | Key | Purpose |
|----------|-----|---------|
| Who's the client? | client_name | CLAUDE.md header, confidentiality context |
| Who's the point of contact? (Name and title) | poc | Communication context |
| What's the deadline? | deadline | CLAUDE.md, urgency calibration |
| What are the deliverables? (Numbered list with brief descriptions) | deliverables | Status table — the cross-session source of truth. Each gets its own folder. |

## Optional Questions

| Question | Key | Ask When |
|----------|-----|----------|
| Are there confidentiality terms? (Scope, duration) | confidentiality | Always ask for client engagements |
| Fee structure? (For reference, not discussion) | fee_structure | If contract available |
| IP ownership? (Work-for-hire, assignment, license-back, etc.) | ip_ownership | If contract available |
| Any special terms? (Not-legal-advice disclaimers, conflicts of interest, etc.) | special_terms | If contract mentions them |
| Working style preferences? | working_style | Always offer. Default: "Professional editor and SME. Flag issues, recommend rewrites, don't rewrite unless asked." |
| Should we set up git? (Recommended) | git_init | Always offer, default yes |

## Document Ingestion

If a contract or SOW is provided, extract:
- Client name and point of contact
- Deadline
- Fee structure
- Confidentiality terms (scope, duration)
- IP ownership
- Numbered deliverables with descriptions
- Special terms (disclaimers, conflicts)

Present extracted data to user for confirmation before scaffolding.

## Directory Structure

```
project-root/
├── 01-deliverable-name/
├── 02-deliverable-name/
├── ...
├── docs/                  (contract, reference documents)
├── resources/             (provided materials, if any)
├── .claude/
│   ├── fieldwork/
│   ├── rules/fieldwork-active.md
│   └── skills/wrap-up/SKILL.md
├── .fieldwork
├── .gitignore
└── CLAUDE.md
```

Deliverable folders are numbered to match the status table. Names are kebab-cased from deliverable descriptions.

## CLAUDE.md Sections

1. **Project Overview** — Client, PoC, deadline, contract reference, confidentiality summary
2. **Deliverables** — Status table with `| # | Deliverable | Folder | Status |` header
3. **Key Files** — Directory map with annotations
4. **Working Style** — User preferences or professional defaults
5. **Confidentiality** — Terms summary if applicable
6. **Version Control** — Explain git-as-memory pattern: markdown is source of truth, generated formats (.docx, .pdf) are gitignored build artifacts, tag delivery points with `git tag`
7. **Web Fetching** — If a web fetch fails, surface the URL and move on

Status conventions: `Not started` · `In progress` · `Draft complete` / `v[N] complete` · `Pending review` · `On hold (reason)` · `Delivered`

When updating status, include date and context: `**v2 complete (YYYY-MM-DD).** Pending client review. See \`02-folder/file.md\`.`

## Wrap-Up Customization

- Sync deliverable status table (check each touched folder)
- Capture lessons: domain patterns, research findings, decisions, workflow insights
- Commit with consulting-appropriate prefixes: `docs:`, `feat:`, `chore:`, `research:`
- Briefing should reference specific deliverable next steps

## .gitignore Additions

```
.DS_Store
*.docx
*.pdf
*.pptx
_outputs/
```
