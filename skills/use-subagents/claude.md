# Claude Code

Opus does everything; effort is the only dial:

- **Main thread:** `medium`. Only the user changes it. Suggest `high` when a
  problem needs harder reasoning, not for routine code.
- **Orchestrating ultracode or a swarm:** `xhigh`, and nothing else gets it.
- **Every subagent**, workers of an ultracode run or swarm included: pass no model or
  effort. The settings already give them the ones in [`SKILL.md`](SKILL.md).

Agent types:

- `general-purpose`, which our own definition keeps lean. In workflow scripts
  pass `agentType: 'general-purpose'`, or workers load everything.
- `web-fetch` for web pages.
- Not `Explore`, `Plan` or `claude`: they load every connector. Use `claude` only
  when a connector's output is too large to read here.
