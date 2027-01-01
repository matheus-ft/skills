# Claude

Stow package for `~/.claude`. [`statusline/`](.claude/statusline/README.md) has its own notes.

- **Rules:** `rules/` stands in for a `~/.claude/CLAUDE.md`.
- **Subagent:** [`general-purpose.md`](.claude/agents/general-purpose.md) replaces the
  built-in one, which starts with every connector, skill and rule of the session. Its model
  and effort are in `settings.json`, which sets them for every subagent.
- **Sync:** at session start [`sync.sh`](.claude/sync/sync.sh) fast-forwards the repos in
  `sync/repos` when nothing local is pending. It never pushes: they are public, and that
  would skip the review.
- **Anthropic's own skills are off** (`syncClaudeAiSkills`). Claude Code would download them
  into `skills/synced/`, inside this repo, and Codex would load them too.
- **`settings.json`** is rewritten by `/config`, `/effort` and `/model`. If a write replaces
  the link, run the install again with `stow -R`.

## claude.ai

It gets the skills as a plugin, defined in
[`marketplace.json`](../.claude-plugin/marketplace.json). Once per account, at
[claude.ai/customize/plugins](https://claude.ai/customize/plugins): add the marketplace
`matheus-ft/skills`, turn on **Sync automatically**, add the plugin.

- It has no `version` on purpose: with one, a push reaches nobody until the number changes.
- It has no `plugin.json` on purpose: Codex would find it through its links and prefix every
  skill with `skills:`.
- It also syncs down to this machine, where `settings.json` turns it off in favour of the
  stowed copy.
- Chat gets the skills but not the base instructions. Those are pasted into the account's own
  instructions.
