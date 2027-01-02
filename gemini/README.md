# Antigravity

The install links [`base-instructions.md`](../instructions/base-instructions.md), followed in
every session, [`skills/`](../skills/) and the `general-purpose` agent into `~/.gemini/config`.
A hook there pulls new commits into this repo and `.dotfiles` when a session starts.

- `/grill-me` runs Antigravity's built-in command, which wins over a skill of the same name.
  Type `/grilling` for the one in this repo.
- Only skills directly inside `skills/` are found, not those in subfolders.
- Google may use prompts from free accounts to improve its products unless **Enable Telemetry**
  is off in `/config`. The choice is saved in the account, so it cannot be set from here.
