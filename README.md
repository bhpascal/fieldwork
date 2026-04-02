# Fieldwork

A Claude Code plugin for knowledge work — consulting, research, writing, and beyond.

If you use Claude Code for **more than code**, Fieldwork gives you project scaffolding, deliverable tracking, session continuity, and embedded AI fluency patterns, all running on local git as invisible infrastructure.

## What It Does

- **Project initialization** from templates (consulting, research, writing, general) or conversational setup
- **Deliverable status tracking** via a CLAUDE.md table that persists across sessions
- **Pre-computed session briefings** — generated at session end, loaded instantly at session start
- **Structured wrap-ups** that commit progress, capture lessons, and prepare the next session
- **Passive work tracking** — knows which deliverables you touched without you telling it
- **AI fluency patterns** — behavioral norms from Anthropic's research on effective human-AI collaboration

## Install

```bash
# Clone into your plugins directory
git clone https://github.com/bhpascal/fieldwork.git ~/.claude/plugins/fieldwork

# Or use ad-hoc for a single session
claude --plugin-dir /path/to/fieldwork
```

## Quick Start

```
/fieldwork:init          # Set up a new project
                         # ... do your work ...
/fieldwork:wrap-up       # End of session — commit, update status, generate briefing
                         # ... next session starts with instant context ...
```

## Commands

| Command | What It Does |
|---------|-------------|
| `/fieldwork:init` | Initialize a new project from a template or custom setup |
| `/fieldwork:wrap-up` | End-of-session ritual: sync status, commit, generate briefing |
| `/fieldwork:status` | View deliverable/milestone status table |
| `/fieldwork:briefing` | View or regenerate the session briefing |
| `/fieldwork:todo` | Generate a printable, interactive HTML checklist from project state |

## Templates

| Template | Best For |
|----------|----------|
| **Consulting** | Client engagements with contracts, SOWs, defined deliverables |
| **Research** | Academic, policy, or market research with sources and methodology |
| **Writing** | Long-form writing with drafts, editorial process, audience awareness |
| **General** | Anything else — events, curricula, grants, planning |
| **Custom** | Conversational setup — answers 3-6 adaptive questions |

## How It Works

### Three-Layer Persistence

| Layer | Mechanism | What It Captures |
|-------|-----------|-----------------|
| Status table | CLAUDE.md | Current state of each deliverable |
| Commit log | Local git | What was done, when, in what order |
| Project memory | `.claude/memory/` | Decisions, lessons, non-obvious context |

### Session Lifecycle

1. **Session start** — Hook reads pre-computed briefing + status table + recent commits. Injects context instantly (no AI needed).
2. **Working** — PostToolUse hook passively tracks which deliverable folders you touch.
3. **Wrap-up** — Updates status table, commits, generates next briefing, captures lessons.
4. **Next session** — Briefing loads instantly with full continuity.

### AI Fluency

Based on [Anthropic's 4D AI Fluency research](https://www.anthropic.com/research/AI-fluency-index), Fieldwork embeds patterns that make human-AI collaboration more effective:

- **Iteration**: Briefings include open questions and suggested focus, not just status dumps
- **Critical evaluation**: Status table requires honest assessment, not permanent "in progress"
- **Directiveness**: Templates encode working style norms upfront
- **Drafts are drafts**: Rules discourage over-polishing early work

## Compatibility

Works alongside other Claude Code plugins (personality-roulette, superpowers, etc.). Fieldwork's rules file (`fieldwork-active.md`) won't collide with other plugins' rules.

## License

MIT
