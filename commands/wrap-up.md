---
name: wrap-up
description: Finalize a Fieldwork session — sync deliverable status, capture lessons, commit progress, generate next-session briefing. Use at end of work session, or when user says "wrap up", "finish up", or "end session".
allowed-tools: Bash(git *)
---

# Fieldwork Wrap-Up

Finalize work at the end of a session. This is the core Fieldwork ritual — it maintains continuity across sessions by updating the status table, committing work, and pre-computing the briefing for next time.

**Important**: If a project-local wrap-up skill exists at `.claude/skills/wrap-up/SKILL.md`, it takes precedence over this command and may have project-specific customizations. Read it first and follow its instructions instead.

## Pre-Flight

1. Verify `.fieldwork` exists (this is a Fieldwork project)
2. Read `.claude/fieldwork/touched.txt` if it exists — this lists deliverable folders that were modified this session (tracked passively by the PostToolUse hook)
3. Read the current CLAUDE.md, especially the deliverable/milestone status table
4. Run `git status` and `git diff --stat` to understand what changed

## Checklist

Execute each step in order. Do not skip steps, but note when a step produces no changes.

### 1. Sync Deliverable/Milestone Status

The CLAUDE.md status table is the project's source of truth across sessions. Update it accurately.

**Process:**
1. Check `.claude/fieldwork/touched.txt` for folders modified this session
2. Also check `git diff --name-only` for uncommitted changes in deliverable folders
3. For each touched deliverable/milestone, assess whether the status has changed
4. Update status entries with date and brief context:
   - `**In progress (YYYY-MM-DD).** Working on [specific aspect].`
   - `**v2 complete (YYYY-MM-DD).** Pending review. See \`folder/file.md\`.`
   - `**Draft complete (YYYY-MM-DD).** Ready for feedback.`
5. Add any new key files created this session to the Key Files section
6. Don't over-document — only update what's actually changed

### 2. Capture Lessons Learned

Review the session for knowledge worth preserving. This is optional — not every session produces insights.

**What to look for:**
- Domain-specific patterns discovered
- Research findings worth preserving
- Issues found in existing materials
- Decisions made and alternatives rejected
- Workflow insights

**Where to record:**
Write to the project memory directory (`~/.claude/projects/<project-path>/memory/`). Use terse entries — these are memory aids, not documentation.

**Skip this step if nothing noteworthy happened.** Don't force insights.

### 3. Commit Progress

1. Run `git status` to see what's changed
2. Review the diff to understand the changes
3. Stage specific files (prefer naming files over `git add -A`)
4. Commit with a conventional prefix:
   - `docs:` — document updates, drafts, analysis
   - `feat:` — new deliverable content, tools, or functionality
   - `chore:` — project setup, maintenance, configuration
   - `research:` — source analysis, literature review, investigation

If there are no changes to commit, note it and move on.

### 4. Generate Next-Session Briefing

This is the key innovation — the briefing loads instantly on the next session start because it's pre-computed now, while you have full context.

Write to `.claude/fieldwork/briefing.md`:

```
[Project Name] — [Template]
Last session: [YYYY-MM-DD]. [1-sentence summary of what was accomplished.]
Next: [1-sentence suggested focus, derived from status table and session context.]

Open questions:
- [Unresolved question from this session]
- [Decision that needs to be made]

Watch out for:
- [Risk or concern flagged during session]
```

**Constraints:**
- Max 5-8 lines total
- The "Open questions" section embeds iteration — it ensures the next session picks up threads rather than starting fresh
- The "Watch out for" section embeds critical evaluation — it flags risks that might otherwise be forgotten
- If there are no open questions or concerns, omit those sections rather than fabricating them

### 5. Append Session Log

Append a timestamped entry to `.claude/fieldwork/session-log.md`:

```markdown
## YYYY-MM-DD

Worked on: [which deliverable(s) or milestone(s)]
Progress: [what got done, 1-2 sentences]
Committed: [commit hash and message] / [nothing to commit]
```

Create the file if it doesn't exist.

### 6. Clear Touched Folders

Delete `.claude/fieldwork/touched.txt` after consuming it. This prevents the next SessionStart from warning about a missed wrap-up.

### 7. Session Summary

Display a formatted summary:

```
Worked on:  [deliverables/milestones touched]
Progress:   [what got done]
Docs:       [what was updated in CLAUDE.md] / [no changes needed]
Learned:    [what was captured in memory] / [nothing noteworthy]
Git:        [commit hash and message] / [working tree clean]
Next up:    [from the briefing you just generated]
```

## Principles

- **Accuracy over completeness** — a wrong status is worse than a missing update
- **The briefing is for your successor** — write it as if a different Claude instance will read it cold
- **Git commits are the session journal** — meaningful messages matter more than perfect staging
- **Don't fabricate** — if there are no open questions, say so. If nothing was learned, say so.
