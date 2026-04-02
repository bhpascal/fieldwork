#!/usr/bin/env bash
# fieldwork: shared library for hook handlers
# Sourced by all hooks. Not executed directly.

export LC_ALL=C

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$SCRIPT_DIR/.." && pwd)}"

# Project-local state paths (relative to $PWD)
FIELDWORK_FILE=".fieldwork"
FIELDWORK_DIR=".claude/fieldwork"
BRIEFING_FILE="$FIELDWORK_DIR/briefing.md"
SESSION_LOG_FILE="$FIELDWORK_DIR/session-log.md"
TOUCHED_FILE="$FIELDWORK_DIR/touched.txt"

# Rules file injected into system prompt
RULES_FILE=".claude/rules/fieldwork-active.md"

# --- Detection ---

# Check if current directory is a Fieldwork project.
# Returns 0 if .fieldwork marker exists, 1 otherwise.
is_fieldwork_project() {
    [ -f "$FIELDWORK_FILE" ]
}

# Ensure .claude/fieldwork/ directory exists for state files.
ensure_fieldwork_dir() {
    mkdir -p "$FIELDWORK_DIR"
}

# --- JSON Utilities ---

# Escape string for JSON embedding using bash parameter substitution.
# Each ${s//old/new} is a single C-level pass -- fast, no external deps.
escape_for_json() {
    local s="$1"
    s="${s//\\/\\\\}"
    s="${s//\"/\\\"}"
    s="${s//$'\n'/\\n}"
    s="${s//$'\r'/\\r}"
    s="${s//$'\t'/\\t}"
    printf '%s' "$s"
}

# --- State Reading ---

# Read a field from the .fieldwork JSON marker.
# Usage: read_fieldwork_meta "project_name"
# Uses jq if available, falls back to grep/sed.
read_fieldwork_meta() {
    local key="$1"
    [ -f "$FIELDWORK_FILE" ] || return

    if command -v jq &>/dev/null; then
        jq -r ".${key} // empty" "$FIELDWORK_FILE" 2>/dev/null || true
    else
        # Try quoted string values first: "key": "value"
        local val
        val=$(grep -o "\"${key}\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" "$FIELDWORK_FILE" \
            | head -1 \
            | sed 's/.*:[[:space:]]*//' \
            | sed 's/^"//;s/"$//' \
            2>/dev/null || true)

        if [ -n "$val" ]; then
            echo "$val"
            return
        fi

        # Fall back to unquoted values (booleans, numbers): "key": true
        grep -o "\"${key}\"[[:space:]]*:[[:space:]]*[^,}]*" "$FIELDWORK_FILE" \
            | head -1 \
            | sed 's/.*:[[:space:]]*//' \
            | sed 's/[[:space:]]*$//' \
            2>/dev/null || true
    fi
}

# Read the pre-computed session briefing.
# Returns empty string if no briefing exists.
read_briefing() {
    if [ -f "$BRIEFING_FILE" ]; then
        cat "$BRIEFING_FILE"
    fi
}

# Extract the deliverable/milestone status table from CLAUDE.md.
# Looks for a markdown table whose header contains both "Deliverable" (or "Milestone")
# and "Status". Returns the full table including header and separator rows.
read_deliverable_table() {
    [ -f "CLAUDE.md" ] || return

    awk '
        /^\|.*([Dd]eliverable|[Mm]ilestone|[Ss]ection).*[Ss]tatus/ {
            printing=1
        }
        printing {
            if (/^\|/) { print }
            else { printing=0 }
        }
    ' "CLAUDE.md"
}

# Read recent git commits for context injection.
# Returns empty string if not a git repo.
read_recent_commits() {
    if [ -d ".git" ] || git rev-parse --git-dir &>/dev/null 2>&1; then
        git log --oneline -5 --no-decorate 2>/dev/null || true
    fi
}

# Read the list of deliverable folders touched this session.
# Returns sorted unique folder names, one per line.
read_touched_folders() {
    if [ -f "$TOUCHED_FILE" ]; then
        sort -u "$TOUCHED_FILE"
    fi
}

# --- Rules File Management ---

# Copy the AI fluency rules from the plugin to the project's .claude/rules/.
write_rules_file() {
    local source="$PLUGIN_ROOT/rules/fieldwork-fluency.md"
    [ -f "$source" ] || return

    mkdir -p "$(dirname "$RULES_FILE")"
    cp "$source" "$RULES_FILE"
}

# Remove the injected rules file.
remove_rules_file() {
    rm -f "$RULES_FILE"
}

# --- Cleanup ---

# Clear the touched folders log (called by wrap-up after consuming it).
clear_touched_folders() {
    rm -f "$TOUCHED_FILE"
}
