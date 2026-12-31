#!/usr/bin/env bash
# Plugins cannot ship rules, so hand them to Claude as session context. Cloud only:
# elsewhere ~/.claude/rules already loads them. Hook output is cut at 10,000 characters.
[ "${CLAUDE_CODE_REMOTE:-}" = true ] || exit 0
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "The user's global instructions for all projects. Follow them as you would their CLAUDE.md."
echo "Here the skills and the \`general-purpose\` agent they mean are prefixed \`skills:\`."
echo
cat "$root/base-instructions.md"
