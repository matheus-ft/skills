# skills

The home of the agentic tools I use, trying to not tie them to any model or provider.

| Path                                                                             | What it is                                                    |
| -------------------------------------------------------------------------------- | ------------------------------------------------------------- |
| [`instructions/base-instructions.md`](instructions/base-instructions.md)         | loaded in every session, so kept short                        |
| [`instructions/general-purpose-agent.md`](instructions/general-purpose-agent.md) | defines the `general-purpose` agent, the same in every client |
| [`skills/`](skills/)                                                             | loaded when a task calls for them                             |
| [`disabled/`](disabled/)                                                         | parked skills, never loaded                                   |
| [`scripts/`](scripts/)                                                           | keep this repo, its copies and `.dotfiles` up to date         |
| [`claude/`](claude/)                                                             | Claude Code, claude.ai                                        |
| [`codex/`](codex/)                                                               | Codex and the ChatGPT desktop app                             |
| [`gemini/`](gemini/)                                                             | Antigravity CLI                                               |

## Install

`stow` puts links in the home folder that point at this repo. Each client then reads these
files directly, so an edit here takes effect as soon as it is saved locally.
The exception is `instructions/general-purpose-agent.md`: run
[`copy-general-purpose-agent.sh`](scripts/copy-general-purpose-agent.sh) after editing it.

1. Clone this repo to `~/Projects/skills`, where the hooks look for it, and install `stow`
   and `gitleaks`.
2. If `~/.claude/skills`, `~/.agents/skills` or `~/.codex/agents` already exists as a normal
   folder, rename it as backup. `stow` does not replace existing folders.
3. Create the links, skipping the lines of clients not in use. Keep the `mkdir`: `stow`
   links a missing folder whole, and the client would then save its logins and history
   inside this repo.

   ```sh
   cd ~/Projects/skills
   mkdir -p ~/.claude ~/.codex ~/.agents ~/.gemini/config
   stow --target ~ claude
   stow --target ~ codex
   stow --target ~ gemini
   ```

   Add `--simulate --verbose` to a line to see what it would do without doing it.
4. Turn on the check that stops a commit containing a password or key:

   ```sh
   git config core.hooksPath .githooks
   ```

Pushing to `master` publishes the skills to claude.ai.

## Skills

| Skill             | From                                                                                             | Licence    |
| ----------------- | ------------------------------------------------------------------------------------------------ | ---------- |
| `use-subagents`   | mine                                                                                             | MIT        |
| `write-docs`      | mine                                                                                             | MIT        |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/frontend-design)       | Apache 2.0 |
| `grill-me`        | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me) | MIT        |
| `grilling`        | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling) | MIT        |
| `handoff`         | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff)  | MIT        |
| `socratic-tutor`  | [janestreet/agent_skills](https://github.com/janestreet/agent_skills/tree/master/socratic-tutor) | MIT        |
| `unslop`          | [backnotprop/pstack](https://github.com/backnotprop/pstack/tree/main/skills/unslop) (disabled)   | MIT        |

A new folder in `skills/` reaches every client; moving it to `disabled/` removes it from
all of them. Name it after the task: Codex picks skills by name, not description.

Copied skills stay verbatim. [`upstream.sh`](scripts/upstream.sh) compares them with their
source and pulls updates, and a weekly PR does the same. To copy another, add it to the table
and to `scripts/upstream.tsv` with `-` as the commit, then run
`scripts/upstream.sh pull <name>`. The repo is public, so only copy what its licence lets me
redistribute.
