#!/usr/bin/env bash
# fieldwork: PostToolUse hook (Write|Edit)
# Passively tracks which deliverable folders are modified during a session.
# Appends folder names to .claude/fieldwork/touched.txt so /fieldwork:wrap-up
# knows what was worked on without asking Claude to reconstruct it.
#
# Borrowed from the Vercel plugin's PostToolUse pattern-detection approach.
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)/lib.sh"

is_fieldwork_project || exit 0

# Read hook input from stdin
INPUT=$(cat)

# Extract the file path from the tool input.
# PostToolUse provides the tool's input parameters.
FILE_PATH=""
if command -v jq &>/dev/null; then
    FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty' 2>/dev/null || true)
fi
if [ -z "$FILE_PATH" ]; then
    FILE_PATH=$(echo "$INPUT" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*:[[:space:]]*//' | sed 's/^"//;s/"$//' 2>/dev/null || true)
fi

[ -n "$FILE_PATH" ] || exit 0

# Resolve to a path relative to the project root
PROJECT_ROOT="$PWD"
REL_PATH="${FILE_PATH#$PROJECT_ROOT/}"

# Skip files outside the project
[ "$REL_PATH" != "$FILE_PATH" ] || exit 0

# Extract the top-level folder name
TOP_FOLDER=$(echo "$REL_PATH" | cut -d'/' -f1)

# Skip non-deliverable directories (dotfiles, common infra dirs)
case "$TOP_FOLDER" in
    .* | node_modules | scripts | _outputs)
        exit 0
        ;;
esac

# Append to touched file (deduped at read time by read_touched_folders)
ensure_fieldwork_dir
echo "$TOP_FOLDER" >> "$TOUCHED_FILE"

exit 0
