# Base instructions

- Find facts yourself, do not make them up nor use hidden-assumptions. Decisions are mine: ask, but give your recommended answer.
- Do not open `.env` files or print what is in them. Running an app that reads them is fine.
- Self-contained work with a clear start and end may go to a subagent, to keep this
  context window free. A tool call or task whose output would fill it with things the
  broader goal does not need must go to one. Read the `use-subagents` skill first.
- Code should be clear, and any documentation complementary to it. Read the `write-docs`
  skill before writing comments, docs, a README or a spec, or changing code they describe.
- End a handoff or a plan for a fresh session with what starts it: a command
  (`claude "<prompt>"`, `codex "<prompt>"`, `agy -i "<prompt>"`) pointing at the file,
  or, with no file, a prompt that is complete on its own.
