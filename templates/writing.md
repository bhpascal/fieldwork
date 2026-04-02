# Writing

## Description

For long-form writing projects — books, reports, articles, whitepapers, proposals, or any structured document with an editorial process. Scaffolds a draft-centric workflow with version tracking, research organization, and audience awareness. Git tracks every revision so you can always get back to any draft.

## Required Questions

| Question | Key | Purpose |
|----------|-----|---------|
| What's this writing project called? | project_name | Names the project |
| Who's the audience? (1 sentence) | audience | Shapes tone, complexity, and CLAUDE.md context |
| What's the purpose? (Inform, persuade, entertain, document, propose?) | purpose | Guides editorial stance |
| What are the major sections or deliverables? | sections | Populates the status table |

## Optional Questions

| Question | Key | Ask When |
|----------|-----|----------|
| Is there a deadline? | deadline | Always offer |
| What's the structure? (Outline, chapter list, or "still figuring it out") | structure | If user has an existing outline |
| Is there a style guide? (AP, Chicago, house style, etc.) | style_guide | If formal publication |
| Target length? (Word count or page count) | target_length | If user has a target |
| Working style preferences? | working_style | Always offer. Default: "Edit and improve, but preserve voice. Flag structural issues before line edits." |
| Git for version history? | git_init | Always offer, default yes |

## Document Ingestion

If drafts or outlines are provided:
- Identify document type (outline, rough draft, polished draft, notes)
- Assess current state (how complete, how polished)
- Extract structure (sections, chapters, parts)
- Note what exists vs. what needs to be written

## Directory Structure

```
project-root/
├── drafts/                (working drafts, organized by section or version)
├── research/              (background research, references, notes)
├── notes/                 (brainstorming, outlines, editorial notes)
├── .claude/
│   ├── fieldwork/
│   ├── rules/fieldwork-active.md
│   └── skills/wrap-up/SKILL.md
├── .fieldwork
├── .gitignore
└── CLAUDE.md
```

## CLAUDE.md Sections

1. **Project Overview** — Title, audience, purpose, deadline
2. **Sections/Deliverables** — Status table with `| # | Section | Status |` header
3. **Key Files** — Directory map
4. **Editorial Standards** — Style guide reference, tone, voice notes
5. **Audience Profile** — Who they are, what they know, what they need
6. **Working Style** — User preferences or editorial defaults

Status conventions for writing: `Not started` · `Outline` · `Rough draft` · `v[N] draft` · `Under review` · `Final` · `Published`

## Wrap-Up Customization

- Sync section status table (check which sections were modified)
- Track draft versions: when a major revision happens, note the version
- Capture editorial notes: structural insights, voice consistency issues, audience concerns
- Commit with: `docs:`, `draft:`, `edit:`, `research:`
- Briefing should note which sections need attention next

## .gitignore Additions

```
.DS_Store
*.pdf
*.docx
*.epub
```
