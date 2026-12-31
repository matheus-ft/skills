---
name: use-subagents
description: How to brief a subagent, and which agent, model and effort to use. Use before spawning a subagent or running a workflow.
---

# Using subagents

Agent types, models and efforts depend on the client. Read the file for yours:
[`claude.md`](claude.md), [`codex.md`](codex.md) or [`antigravity.md`](antigravity.md).

- **Connector and skill work** stays in this thread.
- **The brief is all the agent knows.** One task, with a clear end. Include:
  - goal, exact paths, what is out of scope, and how to verify;
  - the shape and length of the result;
  - whatever could get it stuck that this thread already knows: failed attempts,
    traps, odd commands or environment, decisions made, uncommitted changes;
  - any user or project rule the task touches, since it may load none.

  Leave out background that changes nothing it does.
- If it reports something missing, send that to the same agent instead of
  starting another.
- When it falls short, sharpen its brief or do the work yourself instead of
  raising its effort.
