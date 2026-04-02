# Fieldwork — Claude Code Plugin for Knowledge Work

A Claude Code plugin that brings project scaffolding, deliverable tracking, session continuity, and AI fluency patterns to non-code knowledge work (consulting, research, writing, analysis).

## Architecture

This is a **Claude Code plugin**, not an application. It follows the plugin architecture established by [personality-roulette](~/Code/claude/personality-roulette-plugin):

```
.claude-plugin/plugin.json   — Plugin manifest (name, version, description)
hooks/hooks.json              — Hook definitions (matchers → bash handlers)
hooks-handlers/*.sh           — Bash scripts for lifecycle events
commands/*.md                 — AI-driven skill definitions (5 slash commands)
templates/*.md                — Project templates read by /fieldwork:init
rules/fieldwork-fluency.md    — AI behavioral rules injected into .claude/rules/
scripts/status-line.sh        — Status line display
```

### Design Principle: Programmatic Where Possible, AI Where Necessary

**Hooks (bash)** handle everything deterministic: detection, file reading, rules injection, cleanup, passive file tracking. Zero AI cost, instant execution.

**Commands (markdown skills)** handle everything requiring judgment: project setup, status assessment, session summaries, briefing generation.

### State Machine

Detection: `.fieldwork` JSON marker at project root. All hooks check `is_fieldwork_project()` first and exit silently if absent.

```
Non-Fieldwork dir:  All hooks → exit 0 (silent)
Init session:       SessionStart → exit 0 → /fieldwork:init creates state → SessionEnd cleans rules
Working session:    SessionStart → inject context + rules → work → PostToolUse tracks folders
                    → /fieldwork:wrap-up → commit + briefing → SessionEnd cleans rules
Compaction:         PreCompact (no-op) → SessionStart(compact) → re-inject context
```

Rules lifecycle: written by SessionStart, deleted by SessionEnd, re-created next session.

### Three-Layer Persistence

| Layer | File | Purpose |
|-------|------|---------|
| Status table | `CLAUDE.md` | Deliverable/milestone state — cross-session source of truth |
| Commit log | Local git | Structured session journal, queryable history |
| Project memory | `.claude/memory/` | Decisions, lessons, non-obvious context |

Plus: pre-computed briefing at `.claude/fieldwork/briefing.md` (generated at wrap-up, loaded at session start).

### Key Patterns

- **Status table detection**: The `read_deliverable_table()` awk pattern matches table headers containing (Deliverable|Milestone|Section) AND Status. This is load-bearing — templates MUST generate headers matching this pattern.
- **Pre-computed briefing**: Generated at session END when full context is available. Loaded at session START with zero AI cost. The briefing is a static file read by bash.
- **touched.txt**: PostToolUse hook passively appends folder names for every Write/Edit in deliverable dirs. Wrap-up consumes it. Preserved across SessionEnd for missed-wrap-up detection.
- **Rules injection**: `fieldwork-fluency.md` is copied from plugin source to `.claude/rules/fieldwork-active.md` every session start. Ensures users always get latest rules on plugin update.

## Conventions

- **Bash 3.2 compatible** (macOS default). No associative arrays, no mapfile, no `${var,,}`.
- **No external dependencies**. jq is preferred but grep/sed fallbacks exist for everything.
- **`escape_for_json()`** uses bash parameter substitution (no subshells). Copied from personality-roulette.
- **All hooks exit 0** on error — never block the user's session.
- **Grep fallbacks** must handle optional whitespace: `[[:space:]]*:[[:space:]]*` not just `:`.
- **Template status table headers** must contain "Deliverable", "Milestone", or "Section" AND "Status" to be detected by the awk pattern.
- **Conventional commits**: `docs:`, `feat:`, `chore:`, `refactor:` for this plugin's own development.

## Testing

No automated test suite. Test manually:

1. `claude --plugin-dir .` in a non-Fieldwork directory — verify silence
2. `/fieldwork:init` with each template — verify all files created correctly
3. Edit files in deliverable folders — verify `touched.txt` accumulates
4. `/fieldwork:wrap-up` — verify status sync, commit, briefing generation
5. New session — verify briefing loads, status table injected, rules active
6. `bash -n hooks-handlers/*.sh` — syntax check all scripts
7. `python3 -m json.tool hooks/hooks.json` — validate JSON

## Reference

- **Plugin architecture**: `~/Code/claude/personality-roulette-plugin/`
- **Consulting workflow in production**: `~/Documents/Consulting/FLI-02-Regulation/`
- **Claude Code internals**: `~/Code/claude/claude-leak/CLAUDE.md`
- **AI Fluency research**: https://www.anthropic.com/research/AI-fluency-index
- **Design plan**: `.claude/plans/buzzing-enchanting-backus.md`
