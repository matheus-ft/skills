# Codex

## What Codex gets

The install step (sym)links these into the home folder. The ChatGPT desktop app reads them too.
ChatGPT on the web and mobile, and Codex cloud tasks, cannot see this computer's files, so
they get none of it.

| In this repo                                                         | What it does                                      |
| -------------------------------------------------------------------- | ------------------------------------------------- |
| [`base-instructions.md`](../base-instructions.md)                    | followed in every Codex session                   |
| [`skills/`](../skills/)                                              | used when a task matches a skill's name, or typed as `$name` |
| [`general-purpose.toml`](.codex/agents/general-purpose.toml)         | Codex's own subagent. [`codex.md`](../skills/use-subagents/codex.md) says when it is used and at which effort |
| [`hooks.json`](.codex/hooks.json)                                    | gets the latest version of this repo when a session starts |

## One step after installing

In the ChatGPT desktop app, open **Settings → Hooks → From Config → SessionStart** and click
**Trust**. In the terminal, type `/hooks` instead. A hook is a command that runs by itself,
so Codex refuses to run a new or changed one until its owner has approved it. Without the
approval everything else works, but this repo is not updated automatically.

## Optional: show skill descriptions

Codex normally sees only the names of skills. Showing it the descriptions too may help it
choose, at the cost of a longer prompt in every session.

```sh
codex features disable omit_skill_descriptions   # show descriptions
codex features enable omit_skill_descriptions    # back to names only
```

## Settings to leave alone

- Keep automatic updates off in **Settings → Import** in the desktop app. It copies Claude's
  files over these ones, replacing "Claude" with "Codex" in the text.
- `~/.codex/agents` is one link to the whole folder. Codex refuses an agent file that is
  itself a link.
- Codex's own `config.toml` is not in this repo because it holds details of the machine.
