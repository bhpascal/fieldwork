# Research

## Description

For academic, policy, or market research projects with defined questions, methodologies, and source materials. Scaffolds a source-centric structure with literature tracking, analysis organization, and findings capture. Works for solo research, literature reviews, competitive analysis, policy analysis, or investigative work.

## Required Questions

| Question | Key | Purpose |
|----------|-----|---------|
| What's this research project called? | project_name | Names the project |
| What's the research question or objective? (1-2 sentences) | research_question | Shapes the CLAUDE.md overview and analytical frame |
| What are the key deliverables or outputs? (e.g., report, memo, dataset, presentation) | deliverables | Populates the status table |

## Optional Questions

| Question | Key | Ask When |
|----------|-----|----------|
| What methodology are you using? (e.g., literature review, comparative analysis, case studies, interviews) | methodology | Always ask — shapes directory structure |
| Is there a deadline? | deadline | Always offer |
| What sources or corpus are you working with? | sources | If user has existing materials |
| What's the expected output format? (Markdown, PDF report, slide deck, etc.) | output_format | If deliverable is a document |
| Working style preferences? | working_style | Always offer. Default: "Descriptive-first, normative-second. Surface findings before drawing conclusions." |
| Git for version history? | git_init | Always offer, default yes |

## Document Ingestion

If source documents are provided, inventory them:
- Document type (paper, report, dataset, transcript, etc.)
- Key topics or themes covered
- Relevance to the research question
- Suggested organization (by theme, by source type, chronological)

Present inventory to user for confirmation.

## Directory Structure

```
project-root/
├── sources/               (primary source materials)
├── analysis/              (analytical work, notes, comparisons)
├── drafts/                (output drafts)
├── notes/                 (working notes, scratch)
├── .claude/
│   ├── fieldwork/
│   ├── rules/fieldwork-active.md
│   └── skills/wrap-up/SKILL.md
├── .fieldwork
├── .gitignore
└── CLAUDE.md
```

## CLAUDE.md Sections

1. **Project Overview** — Research question, methodology, timeline
2. **Deliverables** — Status table with `| # | Deliverable | Status |` header
3. **Sources** — Inventory of source materials with status (read, unread, partially analyzed)
4. **Key Files** — Directory map
5. **Methodology** — Analytical approach, frameworks being used
6. **Working Style** — User preferences or research defaults

## Wrap-Up Customization

- Sync deliverable status table
- Update source inventory if new sources were added or analyzed
- Capture findings: patterns, contradictions, gaps in the literature
- Commit with: `research:`, `docs:`, `analysis:`
- Briefing should note which sources remain unanalyzed

## .gitignore Additions

```
.DS_Store
*.pdf
*.docx
```
