#!/usr/bin/env bash
# Delegates to the global installer (~/.cursor/skills). Override install root:
#   COMPOUND_ENGINEERING_SKILLS_HOME=/path/to/.cursor/skills bash scripts/vendor-compound-engineering.sh
exec "${HOME}/.cursor/scripts/vendor-compound-engineering-global.sh" "$@"
