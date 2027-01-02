#!/usr/bin/env bash
# Copies instructions/general-purpose-agent.md into each client's `general-purpose`
# agent, because Claude Code and Codex have no documented way to include a file in an
# agent's. The rest of those files is specific to the client, and edited there.
#
#   copy-general-purpose-agent.sh           update the copies
#   copy-general-purpose-agent.sh --check   fail if one is out of date (the pre-commit hook runs this)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

text=instructions/general-purpose-agent.md
check=${1:-}
stale=0
new=$(mktemp)
trap 'rm -f "$new"' EXIT

# compare <file>: $new holds what the file should be.
compare() {
  cmp -s "$new" "$1" && return
  if [[ $check == --check ]]; then
    echo "$1 does not match $text: run scripts/copy-general-purpose-agent.sh" >&2
    stale=1
  else
    cat "$new" >"$1"
    echo "updated $1"
  fi
}

# Markdown: everything after the frontmatter.
for file in claude/.claude/agents/general-purpose.md gemini/.gemini/config/agents/general-purpose.md; do
  { awk '{ print } /^---$/ && ++n == 2 { exit }' "$file"; echo; cat "$text"; } >"$new"
  compare "$file"
done

# TOML: the lines between the quotes of developer_instructions.
file=codex/.codex/agents/general-purpose.toml
{
  sed "/^developer_instructions = '''\$/q" "$file"
  cat "$text"
  sed -n "/^'''\$/,\$p" "$file"
} >"$new"
compare "$file"

exit "$stale"
