#!/usr/bin/env bash
# fieldwork: status line display
# Shows project name and template type if in a Fieldwork project.
set -euo pipefail

FIELDWORK_FILE=".fieldwork"

if [ ! -f "$FIELDWORK_FILE" ]; then
    exit 0
fi

# Read project name
PROJECT_NAME=""
if command -v jq &>/dev/null; then
    PROJECT_NAME=$(jq -r '.project_name // empty' "$FIELDWORK_FILE" 2>/dev/null || true)
fi
if [ -z "$PROJECT_NAME" ]; then
    PROJECT_NAME=$(grep -o '"project_name"[[:space:]]*:[[:space:]]*"[^"]*"' "$FIELDWORK_FILE" \
        | head -1 \
        | sed 's/.*: *"//' \
        | sed 's/"$//' \
        2>/dev/null || true)
fi

if [ -n "$PROJECT_NAME" ]; then
    echo "Fieldwork: $PROJECT_NAME"
fi
