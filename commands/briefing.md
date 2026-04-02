---
name: briefing
description: View or regenerate the session briefing. Use when user says "show briefing", "what's the briefing", or "regenerate briefing".
argument-hint: "[regenerate]"
---

# Fieldwork Briefing

View or regenerate the pre-computed session briefing.

## Behavior by Argument

### No arguments — Display current briefing

1. Read `.claude/fieldwork/briefing.md`
2. If it exists, display it as-is
3. If it doesn't exist, tell the user: "No briefing found. Run `/fieldwork:wrap-up` at end of session to generate one, or `/fieldwork:briefing regenerate` to create one now."

### `regenerate` — Generate fresh briefing

Generate a new briefing based on current project state. This is the same logic used in wrap-up step 4, but can be run mid-session.

1. Read `.fieldwork` for project name and template
2. Read CLAUDE.md status table for current deliverable/milestone state
3. Read `.claude/fieldwork/session-log.md` for recent session history
4. Read `git log --oneline -5` for recent activity
5. Generate briefing and write to `.claude/fieldwork/briefing.md`:

```
[Project Name] — [Template]
Last session: [YYYY-MM-DD]. [1-sentence summary based on recent commits/log.]
Next: [suggested focus based on status table — what's in progress? what's not started?]

Open questions:
- [Derived from status table and recent work]

Watch out for:
- [Any deliverables at risk, blocked, or overdue]
```

Max 5-8 lines. Omit "Open questions" or "Watch out for" if there's genuinely nothing to flag.
