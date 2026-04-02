#!/usr/bin/env bash
# fieldwork: PreCompact hook
# Preserves session-specific state that lives only in memory/temp files
# before context compaction wipes conversation history.
#
# CLAUDE.md and briefing.md are on disk and survive compaction naturally.
# touched.txt is the only session-specific state worth preserving here —
# it accumulates deliverable folder names from PostToolUse and would otherwise
# need to be reconstructed from git diff after compaction.
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)/lib.sh"

is_fieldwork_project || exit 0

# Nothing to do — touched.txt is already on disk and survives compaction.
# CLAUDE.md is on disk and session-start.sh reads it directly.
# This hook exists as a named extension point for future use.

exit 0
