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

### 3. Generate the HTML

Write a single self-contained HTML file. The default filename is `todo.html` in the project root (or use the argument if provided).

The HTML MUST follow this design system exactly. **Do not improvise the visual design** — the system below was carefully designed to avoid generic AI aesthetics.

---

## Design System

### Design Philosophy

This checklist takes cues from Things 3: tasks are flat list items, not cards. Structure comes from typography and whitespace, not containers. Color is a signal, not a decoration. The interface should feel like a beautifully typeset document, not a web app.

### Fonts

DM Sans (400, 500, 600) for all text. JetBrains Mono (400) for counts, dates, and metadata only. Load from Google Fonts with `display=swap` and system fallback.

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=JetBrains+Mono:wght@400&display=swap" rel="stylesheet">
```

```css
body {
  font-family: 'DM Sans', system-ui, -apple-system, sans-serif;
}
.mono {
  font-family: 'JetBrains Mono', ui-monospace, monospace;
}
```

### Color Tokens

Warm, tinted neutrals. No pure black or pure white. Status colors are muted and used sparingly — inline text and checkbox fills only, never as backgrounds on large surfaces.

```css
:root {
  --bg: #FAF8F5;
  --bg-inset: #F0EDE8;
  --border: #E5E0D8;
  --text-primary: #2C2825;
  --text-secondary: #6B6560;
  --text-tertiary: #857F79;
  --text-hint: #A9A4A0;

  --status-done: #5A8A62;
  --status-active: #4A6E8A;
  --status-blocked: #B5493E;
  --status-pending: #946D2F;

  --check-border: #C4BFBA;
  --check-done: #5A8A62;
  --check-done-bg: rgba(90, 138, 98, 0.06);

  --rule-color: #E5E0D8;
  --callout-border: #D4C9BD;
  --callout-bg: #F5F1EC;
}
```

Dark mode — a separate block, NOT nested inside the light `:root`:

```css
@media (prefers-color-scheme: dark) {
  :root {
    --bg: #1A1614;
    --bg-inset: #2E2824;
    --border: #3D3530;
    --text-primary: #E8E4DE;
    --text-secondary: #9A9590;
    --text-tertiary: #7A7570;
    --text-hint: #5A5550;

    --status-done: #72A87A;
    --status-active: #6A9AB8;
    --status-blocked: #C9615A;
    --status-pending: #D4A04E;

    --check-border: #5A5550;
    --check-done: #72A87A;
    --check-done-bg: rgba(114, 168, 122, 0.08);

    --rule-color: #3D3530;
    --callout-border: #4A4440;
    --callout-bg: #241F1C;
  }
}
```

### HTML Structure

No cards. No wrappers. Sections are created by typography and rules.

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="color-scheme" content="light dark">
  <title>[Project Name] — Checklist</title>
  <!-- fonts here -->
  <style>/* full CSS here */</style>
</head>
<body>

  <header>
    <h1>[Project Name]</h1>
    <p class="subtitle">[1-sentence project description or goal]</p>
    <p class="meta mono">[template] · [date] · <span class="progress-text">[N] of [M]</span> done</p>
  </header>

  <main>
    <!-- One section per deliverable. No card wrapper. -->
    <section class="deliverable" data-group="[id]">
      <div class="section-header">
        <h2>[Deliverable Name] <span class="count mono">[done]/[total]</span></h2>
        <p class="status-note">[Status text — e.g. "In progress. Working on section 3."]</p>
      </div>
      <ul>
        <li role="checkbox" aria-checked="false" tabindex="0" data-key="[unique-key]">
          <span class="check" aria-hidden="true">
            <svg viewBox="0 0 12 12" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M2.5 6L5 8.5L9.5 3.5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
          </span>
          <span class="label">[Task description]</span>
        </li>
      </ul>
    </section>

    <!-- Repeat for each deliverable -->

    <!-- Open questions (only if any exist) -->
    <aside class="callout">
      <h3>Open Questions</h3>
      <ul class="questions">
        <li>[Question from briefing]</li>
      </ul>
    </aside>
  </main>

  <footer>
    <p class="mono">Generated by <a href="https://github.com/bhpascal/fieldwork">Fieldwork</a></p>
  </footer>

  <script>/* single JS block */</script>
</body>
</html>
```

### CSS

#### Layout

```css
* { margin: 0; padding: 0; box-sizing: border-box; }

body {
  background: var(--bg);
  color: var(--text-primary);
  max-width: 640px;
  margin: 0 auto;
  padding: 3rem 2rem 4rem;
  line-height: 1.55;
  -webkit-font-smoothing: antialiased;
}

@media (max-width: 600px) {
  body { padding: 2rem 1.25rem 3rem; }
}
```

#### Header

```css
header {
  margin-bottom: 3rem;
}

header h1 {
  font-size: 1.5rem;
  font-weight: 600;
  letter-spacing: -0.01em;
  color: var(--text-primary);
  margin-bottom: 0.3rem;
}

header .subtitle {
  font-size: 0.95rem;
  color: var(--text-secondary);
  margin-bottom: 0.75rem;
}

header .meta {
  font-size: 0.75rem;
  color: var(--text-hint);
  letter-spacing: 0.02em;
}
```

#### Sections (NOT cards)

Each deliverable is a `<section>` separated by spacing and a thin rule. No background, no border, no shadow, no radius.

```css
.deliverable {
  padding: 1.75rem 0;
  border-top: 1px solid var(--rule-color);
}

.deliverable:last-of-type {
  border-bottom: 1px solid var(--rule-color);
}

.section-header {
  margin-bottom: 1rem;
}

.section-header h2 {
  font-size: 1.05rem;
  font-weight: 600;
  color: var(--text-primary);
  display: flex;
  align-items: baseline;
  gap: 0.6rem;
}

.section-header .count {
  font-size: 0.7rem;
  color: var(--text-hint);
  font-weight: 400;
}

.section-header .status-note {
  font-size: 0.82rem;
  color: var(--text-tertiary);
  margin-top: 0.2rem;
}
```

#### Checkboxes (circular, like Things 3)

```css
ul {
  list-style: none;
}

li[role="checkbox"] {
  display: flex;
  align-items: flex-start;
  gap: 0.75rem;
  padding: 0.5rem 0;
  min-height: 2.75rem;
  cursor: pointer;
  -webkit-user-select: none;
  user-select: none;
  transition: opacity 0.2s ease;
}

li[role="checkbox"]:focus-visible {
  outline: 2px solid var(--status-active);
  outline-offset: 4px;
  border-radius: 4px;
}

.check {
  flex-shrink: 0;
  width: 1.25rem;
  height: 1.25rem;
  border: 1.5px solid var(--check-border);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-top: 0.1rem;
  transition: border-color 0.15s ease, background-color 0.15s ease;
  color: transparent;
}

.check svg {
  width: 0.65rem;
  height: 0.65rem;
  opacity: 0;
  transform: scale(0.5);
  transition: opacity 0.15s ease, transform 0.25s cubic-bezier(0.34, 1.4, 0.64, 1);
}

.label {
  font-size: 0.92rem;
  line-height: 1.5;
  color: var(--text-primary);
  transition: color 0.2s ease;
}

/* Checked state */
li[role="checkbox"].checked {
  opacity: 1;
}

li[role="checkbox"].checked .check {
  border-color: var(--check-done);
  background: var(--check-done);
  color: #FEFDFB;
}

li[role="checkbox"].checked .check svg {
  opacity: 1;
  transform: scale(1);
}

li[role="checkbox"].checked .label {
  color: var(--text-hint);
  text-decoration: line-through;
  text-decoration-color: var(--check-border);
}

/* Completed section: subtle background wash */
.deliverable.all-done {
  background: var(--check-done-bg);
  margin: 0 -1rem;
  padding: 1.75rem 1rem;
  border-radius: 8px;
  border-top-color: transparent;
}
.deliverable.all-done + .deliverable {
  border-top-color: transparent;
}
```

#### Open Questions Callout

Not a card. A left-bordered aside — like a pull quote in editorial design.

```css
.callout {
  margin-top: 2.5rem;
  padding: 1rem 1.25rem;
  border-left: 3px solid var(--callout-border);
  background: var(--callout-bg);
  border-radius: 0 6px 6px 0;
}

.callout h3 {
  font-size: 0.82rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  color: var(--text-tertiary);
  margin-bottom: 0.6rem;
}

.callout .questions {
  list-style: none;
}

.callout .questions li {
  font-size: 0.88rem;
  color: var(--text-secondary);
  padding: 0.25rem 0;
}

.callout .questions li::before {
  content: "? ";
  color: var(--text-hint);
  font-weight: 500;
}
```

#### Footer

```css
footer {
  margin-top: 3rem;
  padding-top: 1.5rem;
  border-top: 1px solid var(--rule-color);
}

footer p {
  font-size: 0.7rem;
  color: var(--text-hint);
}

footer a {
  color: var(--text-tertiary);
  text-decoration: none;
}

footer a:hover {
  text-decoration: underline;
}
```

### Animations

Subtle and functional. The page should feel calm, not performative.

**Section entrance stagger** — sections fade in with consistent 50ms spacing:
```css
@keyframes section-enter {
  from { opacity: 0; transform: translateY(6px); }
  to { opacity: 1; transform: translateY(0); }
}

.deliverable {
  animation: section-enter 0.3s ease-out backwards;
}
/* In JS: set animation-delay = index * 0.05s on each .deliverable */
```

**Check acknowledgement** — a quiet background pulse on the row:
```css
@keyframes row-ack {
  0% { background-color: transparent; }
  25% { background-color: var(--bg-inset); }
  100% { background-color: transparent; }
}
li.just-checked { animation: row-ack 0.4s ease-out; }
```

**Progress text bump** — the count nudges when it changes:
```css
@keyframes bump {
  0%, 100% { transform: scale(1); }
  40% { transform: scale(1.1); }
}
.progress-text.bump { display: inline-block; animation: bump 0.2s ease-out; }
```

**Reduced motion**:
```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

### Print CSS

```css
@media print {
  body {
    padding: 0.5in;
    max-width: none;
    color: #2C2825;
    background: white;
  }

  .deliverable { break-inside: avoid; }

  .check {
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }

  li[role="checkbox"].checked .check {
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }

  .callout {
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
    break-inside: avoid;
  }

  footer { display: none; }

  li[role="checkbox"] { cursor: default; }

  /* Ensure status colors print */
  .deliverable.all-done {
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }
}
```

### JavaScript

One block. Handles: state persistence, checkbox toggling, keyboard interaction, progress updates, section completion detection, entrance stagger.

```javascript
(function() {
  var SK = 'fieldwork-todo:' + location.pathname + ':' + document.title;

  function load() {
    try { return JSON.parse(localStorage.getItem(SK)) || {}; }
    catch(e) { return {}; }
  }

  function save(s) { localStorage.setItem(SK, JSON.stringify(s)); }

  function updateCounts() {
    // Per-section counts
    document.querySelectorAll('.deliverable').forEach(function(sec) {
      var items = sec.querySelectorAll('li[role="checkbox"]');
      var done = sec.querySelectorAll('li[role="checkbox"].checked');
      var count = sec.querySelector('.count');
      if (count) count.textContent = done.length + '/' + items.length;
      sec.classList.toggle('all-done', items.length > 0 && items.length === done.length);
    });

    // Global count
    var total = document.querySelectorAll('li[role="checkbox"]').length;
    var done = document.querySelectorAll('li[role="checkbox"].checked').length;
    var el = document.querySelector('.progress-text');
    if (el) {
      el.textContent = done + ' of ' + total;
      el.classList.remove('bump');
      void el.offsetWidth;
      el.classList.add('bump');
    }
  }

  // Entrance stagger
  document.querySelectorAll('.deliverable').forEach(function(sec, i) {
    sec.style.animationDelay = (i * 0.05) + 's';
  });

  // Restore state
  var state = load();
  document.querySelectorAll('li[role="checkbox"]').forEach(function(li) {
    if (state[li.dataset.key]) {
      li.classList.add('checked');
      li.setAttribute('aria-checked', 'true');
    }
  });

  // Toggle handler
  function toggle(li) {
    li.classList.toggle('checked');
    var isChecked = li.classList.contains('checked');
    li.setAttribute('aria-checked', String(isChecked));

    if (isChecked) {
      li.classList.add('just-checked');
      li.addEventListener('animationend', function() {
        li.classList.remove('just-checked');
      }, { once: true });
    }

    var s = load();
    if (isChecked) { s[li.dataset.key] = true; }
    else { delete s[li.dataset.key]; }
    save(s);
    updateCounts();
  }

  // Click + keyboard
  document.querySelectorAll('li[role="checkbox"]').forEach(function(li) {
    li.addEventListener('click', function() { toggle(this); });
    li.addEventListener('keydown', function(e) {
      if (e.key === ' ' || e.key === 'Enter') {
        e.preventDefault();
        toggle(this);
      }
    });
  });

  updateCounts();
})();
```

---

### 4. Write the File and Open It

Write the HTML to the project directory (default: `todo.html`, or use argument).
Offer to open it: `open todo.html` (macOS).

## Key Principles

- **No cards** — structure comes from typography, spacing, and thin rules. This is a document, not a dashboard.
- **Circular checkboxes** — like Things 3. Squares read as forms; circles read as lists.
- **Flat hierarchy** — deliverables are section headers, tasks are list items. No nesting, no wrappers.
- **Self-contained** — single HTML file, works offline (fonts degrade to system-ui).
- **Print-first** — must look good on paper. `break-inside: avoid`, explicit print colors, no footer.
- **Accessible** — `role="checkbox"`, `aria-checked`, `tabindex="0"`, keyboard Enter/Space, `:focus-visible`.
- **Warm and approachable** — DM Sans, tinted neutrals, generous spacing. Not a terminal dump.
- **Decomposition is the value** — the AI breaks deliverables into concrete next steps. That's the point of this command.
