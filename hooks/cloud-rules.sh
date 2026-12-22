#!/usr/bin/env bash
# Plugins cannot ship rules, so hand them to Claude as session context. Cloud only:
# elsewhere ~/.claude/rules already loads them.
[ "${CLAUDE_CODE_REMOTE:-}" = true ] || exit 0
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "The user's global instructions for all projects. Follow them as you would their CLAUDE.md."
echo "Here the \`general-purpose\` agent they mean is named \`skills:general-purpose\`."
for f in "$root"/claude/.claude/rules/*.md; do echo; cat "$f"; done
