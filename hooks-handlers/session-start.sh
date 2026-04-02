#!/usr/bin/env bash
# fieldwork: SessionStart hook
# startup|clear = new session (full briefing)
# resume|compact = continuing session (abbreviated context)
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)/lib.sh"

is_fieldwork_project || exit 0

# Read hook input from stdin
INPUT=$(cat)

# Determine trigger type
TRIGGER=""
if command -v jq &>/dev/null; then
    TRIGGER=$(echo "$INPUT" | jq -r '.session_event // empty' 2>/dev/null || true)
fi
if [ -z "$TRIGGER" ]; then
    TRIGGER=$(echo "$INPUT" | grep -o '"session_event":"[^"]*"' | head -1 | sed 's/.*":"//' | sed 's/".*//' 2>/dev/null || true)
fi
TRIGGER="${TRIGGER:-startup}"

# Ensure state directory exists
ensure_fieldwork_dir

# Read project metadata
PROJECT_NAME=$(read_fieldwork_meta "project_name")
TEMPLATE=$(read_fieldwork_meta "template")
PROJECT_NAME="${PROJECT_NAME:-Fieldwork Project}"
TEMPLATE="${TEMPLATE:-general}"

# Copy latest fluency rules into project
write_rules_file

# Read project state
BRIEFING=$(read_briefing)
STATUS_TABLE=$(read_deliverable_table)
RECENT_COMMITS=$(read_recent_commits)
STALE_TOUCHED=$(read_touched_folders)

# Build context based on trigger type
case "$TRIGGER" in
    resume|compact)
        CONTEXT="FIELDWORK PROJECT (continuing): ${PROJECT_NAME}"
        if [ -n "$STATUS_TABLE" ]; then
            CONTEXT="${CONTEXT}\n\nDELIVERABLE STATUS:\n${STATUS_TABLE}"
        fi
        CONTEXT="${CONTEXT}\n\nContinue from where you left off. Deliverable status above is the current source of truth."
        ;;
    *)
        CONTEXT="FIELDWORK PROJECT: ${PROJECT_NAME} (${TEMPLATE})"

        if [ -n "$BRIEFING" ]; then
            CONTEXT="${CONTEXT}\n\nSESSION BRIEFING:\n${BRIEFING}"
        else
            CONTEXT="${CONTEXT}\n\nNo briefing available. Run /fieldwork:wrap-up at end of session to generate one."
        fi

        if [ -n "$STATUS_TABLE" ]; then
            CONTEXT="${CONTEXT}\n\nDELIVERABLE STATUS:\n${STATUS_TABLE}"
        fi

        if [ -n "$RECENT_COMMITS" ]; then
            CONTEXT="${CONTEXT}\n\nRECENT ACTIVITY:\n${RECENT_COMMITS}"
        fi

        if [ -n "$STALE_TOUCHED" ]; then
            CONTEXT="${CONTEXT}\n\nNOTE: Previous session ended without a wrap-up. These folders were modified:\n${STALE_TOUCHED}\nConsider running /fieldwork:wrap-up to sync status and generate a briefing before starting new work."
        fi

        CONTEXT="${CONTEXT}\n\nReview CLAUDE.md for full project context. Check deliverable status before starting work."
        ;;
esac

ESCAPED=$(escape_for_json "$CONTEXT")

# Build one-liner for system message
DISPLAY="Fieldwork: ${PROJECT_NAME}"
DISPLAY_ESCAPED=$(escape_for_json "$DISPLAY")

cat <<EOF
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "${ESCAPED}"
  },
  "systemMessage": "${DISPLAY_ESCAPED}"
}
EOF
