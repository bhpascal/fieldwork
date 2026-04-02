---
name: init
description: Initialize a new Fieldwork project with templates, deliverable tracking, and session continuity. Use when starting a new project, setting up a workspace, or when the user says "fieldwork init", "set up this project", or "new project".
allowed-tools: Bash(git *), Bash(mkdir *), Bash(ls *), Bash(chmod *)
---

# Fieldwork Init

Set up a new project workspace with deliverable tracking, session continuity, and AI fluency patterns.

## Pre-Flight

1. **Check for existing project**: If `.fieldwork` exists in the current directory, warn the user and offer to reconfigure. Do NOT silently overwrite.
2. **Check for existing wrap-up skill**: If `.claude/skills/wrap-up/SKILL.md` already exists (from another plugin or manual setup), warn the user that Fieldwork will replace it. Ask for confirmation before overwriting.
3. **Survey the directory**: Glob for existing files — contracts, SOWs, documents, drafts, source materials. Inventory what's already here. This context informs template selection and document ingestion.

## Template Selection

Present the available templates using AskUserQuestion. Read each template file from `$CLAUDE_PLUGIN_ROOT/templates/` to understand what it offers.

**Available templates:**

| Template | File | Best For |
|----------|------|----------|
| **Consulting** | `templates/consulting.md` | Client engagements with contracts/SOWs, defined deliverables, confidentiality |
| **Research** | `templates/research.md` | Academic, policy, or market research with sources and methodology |
| **Writing** | `templates/writing.md` | Long-form writing with drafts, editorial process, audience awareness |
| **General** | `templates/general.md` | Anything else — events, curricula, grants, analysis, planning |
| **Custom** | *(no template file)* | Conversational setup — you generate adaptive questions based on the project description |

Present these options with brief descriptions. If the user has already described their project, recommend the best-fit template based on what they said.

## Template-Driven Setup (Consulting, Research, Writing, General)

1. **Read the template**: Read the selected template file from `$CLAUDE_PLUGIN_ROOT/templates/`. It defines required questions, optional questions, document ingestion instructions, directory structure, CLAUDE.md sections, and wrap-up customization.
2. **Document ingestion**: If the user provided a document (contract, SOW, brief, etc.), read it and extract the fields specified in the template's "Document Ingestion" section. Present extracted data to the user for confirmation.
3. **Ask questions**: Use AskUserQuestion for the template's required questions. Batch 2-3 questions at a time (don't overwhelm). Then offer optional questions. Skip questions already answered by document ingestion.
4. **Scaffold**: Proceed to the Scaffolding section below.

## Custom Setup

When the user selects "Custom":

1. **Get the project description**: Ask the user to describe their project in 1-3 sentences. What is it? What's the goal? What does "done" look like?
2. **Generate adaptive questions**: Based on their description, generate 3-6 questions that will help you scaffold the right project structure. Follow these principles:
   - One question at a time (use AskUserQuestion)
   - Multiple choice where possible — easier to answer than open-ended
   - Focus on: deliverables/milestones, timeline, working style, directory needs
   - Don't ask more than 6 questions total
3. **Determine structure from answers**: Based on the conversation, decide:
   - Directory structure (what folders to create)
   - CLAUDE.md sections (what context to capture)
   - Deliverable/milestone definitions (what goes in the status table)
   - Wrap-up customization (what to check at session end)
   - .gitignore entries
4. **Scaffold**: Proceed to the Scaffolding section below.

## Scaffolding

Execute these steps in order:

### 1. Create Directory Structure

Create the directories specified by the template (or derived from custom Q&A). Use `mkdir -p`.

### 2. Generate CLAUDE.md

Generate a CLAUDE.md file tailored to the project. It MUST include:

- **Project overview** — name, goal, and key metadata from the template
- **Status table** — the deliverable/milestone table with a header containing both the word "Deliverable" (or "Milestone") AND "Status". This header pattern is how the SessionStart hook detects and extracts the table. Use this exact format:

```markdown
| # | Deliverable | Folder | Status |
|---|-------------|--------|--------|
| 1 | [Description] | `01-folder/` | Not started |
```

Or for non-consulting projects:

```markdown
| # | Milestone | Status |
|---|-----------|--------|
| 1 | [Description] | Not started |
```

- **Key Files** — directory map with annotations
- **Working Style** — user's preferences or template defaults
- Any template-specific sections (confidentiality, methodology, editorial standards, etc.)

### 3. Generate Project-Local Wrap-Up Skill

Write a wrap-up skill to `.claude/skills/wrap-up/SKILL.md`. This overrides global wrap-up with a project-appropriate version. Base it on the template's "Wrap-Up Customization" section. The skill should follow this structure:

```markdown
---
name: wrap-up
description: Finalize work at end of session. Update status, capture learnings, commit, generate briefing.
---

# Wrap Up ([Project Name])

Finalize work at the end of a session.

## Checklist

### 1. Sync Status Table
[Template-specific status sync instructions]

### 2. Capture Lessons Learned
[What to look for, where to record it]

### 3. Commit Progress
git status, review diff, stage specific files, commit with conventional prefix.
[Template-specific commit types]

### 4. Generate Next-Session Briefing
Write `.claude/fieldwork/briefing.md` with:
- Project name and template type
- Last session date and 1-sentence summary
- Suggested next focus
- Open questions (unresolved from this session)
- Watch out for (risks or concerns flagged)
Max 5-8 lines. This is what loads instantly on next session start.

### 5. Append Session Log
Append timestamped entry to `.claude/fieldwork/session-log.md`:
`## [date]`
`Worked on: [deliverables]`
`Progress: [what got done]`
`Committed: [hash and message] / [nothing to commit]`

### 6. Session Summary
Display: Worked on / Progress / Docs / Learned / Git / Next up
```

### 4. Write .fieldwork Marker

Write the `.fieldwork` JSON marker:

```json
{
  "version": 1,
  "template": "[selected template name]",
  "created": "[YYYY-MM-DD]",
  "project_name": "[project name]",
  "auto_commit_on_exit": false
}
```

### 5. Ensure State Directories

```bash
mkdir -p .claude/fieldwork
mkdir -p .claude/rules
mkdir -p .claude/skills/wrap-up
```

### 6. Copy AI Fluency Rules

Copy `$CLAUDE_PLUGIN_ROOT/rules/fieldwork-fluency.md` to `.claude/rules/fieldwork-active.md`.

### 7. Git Init (if selected)

If the user chose git:
1. Run `git init`
2. Write `.gitignore` with template-specific entries
3. **Do NOT auto-commit.** Offer the initial commit to the user.

### 8. Generate Initial Briefing

Write `.claude/fieldwork/briefing.md` with a brief project overview so the next session starts clean:

```
[Project Name] — [Template]
Initialized: [date].
Next: [suggested first task based on deliverables/milestones].
```

### 9. Offer Initial Commit

Ask if the user wants the setup committed. Don't auto-commit. If yes, use a conventional commit message like `chore: initialize fieldwork project ([template])`.

## Key Principles

- **One question at a time** when using AskUserQuestion (batch 2-3 max)
- **Don't over-scaffold** — create what's needed now, not what might be needed later
- **Status table format is load-bearing** — the header MUST contain "Deliverable" or "Milestone" AND "Status" for the SessionStart hook to detect it
- **Markdown is source of truth** — generated formats (.docx, .pdf) are build artifacts
- **Git is invisible infrastructure** — the user should never need to think about git commands
