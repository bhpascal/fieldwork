---
name: todo
description: Generate a printable, interactive HTML checklist from the project's deliverables and tasks. Use when user says "create todo list", "make a checklist", "print tasks", or "fieldwork todo".
argument-hint: "[filename]"
allowed-tools: Bash(open *)
---

# Fieldwork Todo List

Generate a self-contained HTML checklist from the project's current deliverables, milestones, and tasks. The output is a single `.html` file that can be opened in any browser, printed cleanly, or emailed.

## Process

### 1. Gather Project State

Read these sources to build the checklist:

- `.fieldwork` — project name, template type
- `CLAUDE.md` — deliverable/milestone status table, key files, project overview
- `.claude/fieldwork/briefing.md` — next suggested focus, open questions
- `.claude/fieldwork/session-log.md` — recent session history (last 3-5 entries)
- `git log --oneline -10` — recent activity

### 2. Decompose Into Checkable Items

For each deliverable/milestone in the status table:

- Break it into concrete next steps (3-7 checkable items per deliverable)
- Use your judgment about what the actual next steps are based on file contents, status, and context
- Mark items as already-checked if the status indicates they're done
- Include a brief note about what's in progress or blocked

Also add an **"Open Questions"** section if the briefing has any.

### 3. Read the Design System

Read `$CLAUDE_PLUGIN_ROOT/commands/references/todo-design-system.md` for the complete HTML structure, CSS, JavaScript, and design tokens. Follow it exactly — do not improvise the visual design.

The design system specifies: Things 3-inspired flat layout (no cards), circular checkboxes, warm tinted neutrals, DM Sans typography, full dark mode, print CSS, ARIA accessibility, and keyboard interaction.

### 4. Generate the HTML

Assemble a single self-contained HTML file using the design system reference. Fill in the project-specific content: deliverable names, status notes, decomposed tasks, open questions.

Write to the project directory (default: `todo.html`, or use the argument if provided).

### 5. Open It

Offer to open the file: `open todo.html` (macOS).

## Key Principles

- **No cards** — structure comes from typography, spacing, and thin rules. This is a document, not a dashboard.
- **Circular checkboxes** — like Things 3. Squares read as forms; circles read as lists.
- **Flat hierarchy** — deliverables are section headers, tasks are list items. No nesting, no wrappers.
- **Self-contained** — single HTML file, works offline (fonts degrade to system-ui).
- **Print-first** — must look good on paper. `break-inside: avoid`, explicit print colors, no footer.
- **Accessible** — `role="checkbox"`, `aria-checked`, `tabindex="0"`, keyboard Enter/Space, `:focus-visible`.
- **Decomposition is the value** — the AI breaks deliverables into concrete next steps. That's the point of this command.
