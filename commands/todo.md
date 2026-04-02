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

- Create a card with the deliverable name and current status
- Break it into concrete next steps (3-7 checkable items per deliverable)
- Use your judgment about what the actual next steps are based on file contents, status, and context
- Mark items as already-checked if the status indicates they're done
- Include a brief note about what's in progress or blocked

Also add an **"Open Questions"** section if the briefing has any.

### 3. Generate the HTML

Write a single self-contained HTML file. The default filename is `todo.html` in the project root (or use the argument if provided).

The HTML MUST follow this design system exactly:

#### Design System

**Fonts**: DM Sans (400, 500, 600, 700) for interface text. JetBrains Mono (400, 500) for metadata/dates. Load from Google Fonts with system-ui fallback.

**Color Tokens** (CSS custom properties on `:root`):

```css
/* Light mode (default) */
--bg: #FAF8F5;
--bg-raised: #FFFFFF;
--bg-inset: #F0EDE8;
--border: #E5E0D8;
--border-subtle: #EDE9E3;
--text-primary: #2C2825;
--text-secondary: #6B6560;
--text-tertiary: #76706A;
--radius-sm: 4px;
--radius-md: 8px;
--radius-lg: 12px;
--shadow-sm: 0 1px 4px rgba(44,40,37,0.08);
--shadow-md: 0 4px 16px rgba(44,40,37,0.1), 0 1px 4px rgba(44,40,37,0.06);

/* Status colors */
--status-done: #5A8A62;
--status-done-subtle: rgba(90,138,98,0.08);
--status-done-border: rgba(90,138,98,0.20);
--status-active: #4A6E8A;
--status-active-subtle: rgba(74,110,138,0.08);
--status-active-border: rgba(74,110,138,0.20);
--status-blocked: #B5493E;
--status-blocked-subtle: rgba(181,73,62,0.08);
--status-blocked-border: rgba(181,73,62,0.20);
--status-pending: #946D2F;
--status-pending-subtle: rgba(148,109,47,0.08);
--status-pending-border: rgba(148,109,47,0.20);

/* Check state */
--check-done: #5A8A62;
--check-box-border: #B0AAA4;
--text-on-accent: #FFFFFF;

/* Dark mode */
@media (prefers-color-scheme: dark) {
  :root {
    --bg: #1A1614;
    --bg-raised: #241F1C;
    --bg-inset: #2E2824;
    --border: #3D3530;
    --border-subtle: #332C28;
    --text-primary: #E8E4DE;
    --text-secondary: #9A9590;
    --text-tertiary: #8E8882;
    --shadow-sm: 0 1px 4px rgba(0,0,0,0.2);
    --shadow-md: 0 4px 16px rgba(0,0,0,0.3), 0 1px 4px rgba(0,0,0,0.15);
    --status-done: #72A87A;
    --status-done-subtle: rgba(114,168,122,0.10);
    --status-done-border: rgba(114,168,122,0.25);
    --status-active: #6A9AB8;
    --status-active-subtle: rgba(106,154,184,0.10);
    --status-active-border: rgba(106,154,184,0.25);
    --status-blocked: #C9615A;
    --status-blocked-subtle: rgba(201,97,90,0.10);
    --status-blocked-border: rgba(201,97,90,0.25);
    --status-pending: #D4A04E;
    --status-pending-subtle: rgba(212,160,78,0.10);
    --status-pending-border: rgba(212,160,78,0.25);
    --check-done: #72A87A;
    --check-box-border: #5A5550;
  }
}
```

#### HTML Structure

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="color-scheme" content="light dark">
  <title>[Project Name] — Checklist</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
  <style>/* Full CSS here */</style>
</head>
<body>
  <header>
    <h1>[Project Name]</h1>
    <p class="meta">[Template] · Generated [date] · [N of M] complete</p>
    <div class="progress-bar"><div class="progress-fill" style="width: [X]%"></div></div>
  </header>

  <main>
    <!-- One card per deliverable/milestone -->
    <section class="card [status-class]">
      <div class="card-header">
        <h2>[Deliverable Name]</h2>
        <span class="status-badge [status]">[Status Text]</span>
      </div>
      <ul data-group="[deliverable-id]">
        <li data-key="[unique-key]">
          <span class="check-icon"><svg>...</svg></span>
          <span class="item-text">[Task description]</span>
        </li>
        <!-- More items -->
      </ul>
    </section>

    <!-- Open questions section (if any) -->
    <section class="card questions">
      <h2>Open Questions</h2>
      <ul>
        <li>[Question from briefing]</li>
      </ul>
    </section>
  </main>

  <footer>
    <p>Generated by <a href="https://github.com/bhpascal/fieldwork">Fieldwork</a> for Claude Code</p>
  </footer>

  <script>/* Checkbox interactivity + localStorage */</script>
</body>
</html>
```

#### Key CSS Patterns

**Body**: `max-width: 720px; margin: 0 auto; padding: 2rem;` Font: DM Sans.

**Cards**: White/raised background, 1px border, 12px radius, top accent bar (3px colored stripe matching status). Shadow-sm on hover.

**Status badge**: Inline pill. Background uses status-subtle color, border uses status-border color, text uses status color.

**Checkboxes**: Custom-styled. 1rem square, border-radius 4px, 1.5px border. Checked state: filled with --check-done, white SVG checkmark scales in with `cubic-bezier(0.34, 1.56, 0.64, 1)`. Checked text gets `opacity: 0.45` and strikethrough.

**Progress bar**: Full width under header. 6px tall, rounded, bg-inset background, status-done fill.

**Status-to-color mapping**:
- Delivered / Complete → `--status-done` (green)
- In progress / Draft complete → `--status-active` (blue)
- On hold / Blocked → `--status-blocked` (red)
- Not started / Pending → `--status-pending` (amber)

#### Animations & Micro-Interactions

These are what separate "generated HTML" from "something that feels crafted." Respect `prefers-reduced-motion`.

**Card entrance stagger** — cards fade up with 60ms delay between each:
```css
@keyframes card-enter {
  from { opacity: 0; transform: translateY(8px); }
  to { opacity: 1; transform: translateY(0); }
}
.card { animation: card-enter 0.35s ease-out backwards; }
.card:nth-child(1) { animation-delay: 0s; }
.card:nth-child(2) { animation-delay: 0.06s; }
.card:nth-child(3) { animation-delay: 0.08s; }
/* continue incrementally */
```

**Check acknowledgement** — subtle bg flash when item is checked:
```css
@keyframes row-acknowledge {
  0% { background-color: transparent; }
  30% { background-color: var(--bg-inset); }
  100% { background-color: transparent; }
}
li.just-checked { animation: row-acknowledge 0.4s ease-out; }
```

**Checkmark spring** — SVG check scales in with overshoot:
```css
li .check-icon svg {
  opacity: 0;
  transform: scale(0.5);
  transition: opacity 0.15s ease-out, transform 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
}
li.checked .check-icon svg {
  opacity: 1;
  transform: scale(1);
}
```

**Progress bar smooth fill** — width transitions smoothly:
```css
.progress-fill {
  transition: width 0.4s cubic-bezier(0.22, 1, 0.36, 1);
}
```

**Progress counter bump** — number scales up briefly when it changes:
```css
@keyframes counter-bump {
  0%, 100% { transform: scale(1); }
  40% { transform: scale(1.12); }
}
.progress-text.bump { animation: counter-bump 0.25s ease-out; }
```

**Card completion glow** — when all items in a card are checked, the accent bar grows and the card gets a subtle glow:
```css
.card.all-done::before { height: 5px; }
.card.all-done {
  border-color: var(--status-done-border);
  box-shadow: 0 0 0 1px var(--status-done-border), var(--shadow-sm);
}
```

**Hover lift on cards** (desktop only):
```css
@media (hover: hover) {
  .card { transition: transform 0.2s ease, box-shadow 0.2s ease; }
  .card:hover { transform: translateY(-1px); box-shadow: var(--shadow-md); }
}
```

**Reduced motion override**:
```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

In the JavaScript, add the `just-checked` class on check and remove it after animation:
```javascript
li.addEventListener('click', function() {
  this.classList.toggle('checked');
  if (this.classList.contains('checked')) {
    this.classList.add('just-checked');
    this.addEventListener('animationend', function() {
      this.classList.remove('just-checked');
    }, { once: true });
  }
  // ... save state, update progress
  
  // Check if all items in this card are done
  var card = this.closest('.card');
  var items = card.querySelectorAll('ul[data-group] li');
  var checked = card.querySelectorAll('ul[data-group] li.checked');
  card.classList.toggle('all-done', items.length === checked.length);
  
  // Bump the progress counter
  var counter = document.querySelector('.progress-text');
  if (counter) {
    counter.classList.remove('bump');
    void counter.offsetWidth; // force reflow
    counter.classList.add('bump');
  }
});
```

#### JavaScript (Minimal)

```javascript
(function() {
  var SK = 'fieldwork-todo:' + document.title;

  function loadState() {
    try { return JSON.parse(localStorage.getItem(SK)) || {}; } 
    catch(e) { return {}; }
  }

  function saveState(state) {
    localStorage.setItem(SK, JSON.stringify(state));
  }

  function updateProgress() {
    var total = document.querySelectorAll('ul[data-group] li').length;
    var done = document.querySelectorAll('ul[data-group] li.checked').length;
    var pct = total ? Math.round((done / total) * 100) : 0;
    var fill = document.querySelector('.progress-fill');
    var meta = document.querySelector('.progress-text');
    if (fill) fill.style.width = pct + '%';
    if (meta) meta.textContent = done + ' of ' + total + ' complete';
  }

  // Restore saved state
  var state = loadState();
  document.querySelectorAll('ul[data-group] li').forEach(function(li) {
    if (state[li.dataset.key]) li.classList.add('checked');
  });

  // Click handler
  document.querySelectorAll('ul[data-group] li').forEach(function(li) {
    li.addEventListener('click', function() {
      this.classList.toggle('checked');
      var s = loadState();
      if (this.classList.contains('checked')) {
        s[this.dataset.key] = true;
      } else {
        delete s[this.dataset.key];
      }
      saveState(s);
      updateProgress();
    });
  });

  updateProgress();
})();
```

#### Print CSS

```css
@media print {
  body { padding: 0.5in; max-width: none; }
  .card { break-inside: avoid; box-shadow: none; border: 1px solid #ddd; }
  .progress-bar { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
  footer { display: none; }
  ul li { cursor: default; }
  ul li.checked .check-icon { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
}
```

#### Accessibility

- `:focus-visible` outlines on all interactive elements
- `role="checkbox"` and `aria-checked` on list items
- `tabindex="0"` on checkable items
- `prefers-reduced-motion: reduce` disables animations

### 4. Write the File and Open It

Write the HTML to the project directory (default: `todo.html`, or use argument).
Offer to open it: `open todo.html` (macOS).

## Key Principles

- **Self-contained**: Single HTML file, no build step, works offline (fonts degrade gracefully to system-ui)
- **Print-first**: Must look good on paper. Use `break-inside: avoid` on cards, explicit print colors.
- **Not a task manager**: This is a snapshot, not a live system. The CLAUDE.md status table is the source of truth. The HTML is a friendly view of it.
- **Decomposition is the value**: The user could read the status table in CLAUDE.md. The todo list adds value by breaking deliverables into concrete next steps — that's the AI judgment part.
- **Warm and approachable**: This is for "less-than-technically-adept folks who don't love monospaced fonts." DM Sans, warm colors, generous spacing. Not a terminal dump.
