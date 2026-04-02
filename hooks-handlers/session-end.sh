#!/usr/bin/env bash
# fieldwork: SessionEnd hook
# Cleans up injected rules and session state.
# Optionally auto-commits if configured in .fieldwork.
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)/lib.sh"

is_fieldwork_project || exit 0

# Clean up injected rules
remove_rules_file

# NOTE: We intentionally preserve touched.txt — if the user forgot to wrap up,
# the next session's wrap-up can still see what was modified last time.
# SessionStart will note the stale touched.txt and nudge toward wrap-up.

# Auto-commit on exit if configured
AUTO_COMMIT=$(read_fieldwork_meta "auto_commit_on_exit")
if [ "$AUTO_COMMIT" = "true" ]; then
    if [ -d ".git" ] || git rev-parse --git-dir &>/dev/null 2>&1; then
        # Only commit if there are actual changes
        if ! git diff --quiet HEAD 2>/dev/null || [ -n "$(git ls-files --others --exclude-standard 2>/dev/null)" ]; then
            git add -A 2>/dev/null || true
            git commit -m "chore: fieldwork auto-save (session end)" 2>/dev/null || true
        fi
    fi
fi

exit 0
