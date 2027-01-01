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
- **Subagents push nothing** unless their brief says to. Put that in the brief, since not
  every agent type starts out knowing it.
- **Review of large or hard-to-undo work** goes to an agent that did not write it. Give it
  the request and the diff, new files included. Ask only for gaps that affect correctness,
  not style: a reviewer asked for problems always finds some.
  - The reviewer is Gemini, unless Gemini wrote the work: `delegate_task` (T3 Code) with
    the Helium `target` below.
  - If Gemini wrote it or is unavailable, use another provider the same way
    (`orchestrator_capabilities` lists them), else a fresh agent of your own. Say which
    one reviewed.
- If it reports something missing, send that to the same agent instead of
  starting another.
- When it falls short, sharpen its brief or do the work yourself instead of
  raising its effort.

## Current models

Chosen for the models and plans available now, so expect them to change. Names and efforts
for subagents are only here and, for Claude Code, in `settings.json`.

| | Normal | High | Why |
|---|---|---|---|
| Opus 5.6 | low | | This version works well at this effort. A newer one may need another effort, so the user picks it. |
| Helium | medium | high | Better than Hydrogen. Neon, or high every time, would use too much of the allowance. |
| Sol | low | medium | Stands in for Helium. Any recent version is good enough, so take the newest one on offer. |

Use high only when the user asks. How to start each:

- **Opus**, in Claude Code: pass no model or effort. The settings already do.
- **Helium**, in T3 Code: `delegate_task` with this `target`:
  `{"providerInstanceId": "antigravity", "model": "gemini-helium", "options": {"thought_level": "medium"}}`.
- **Helium**, in Antigravity: `invoke_subagent` with `Model: "Gemini Helium (Medium)"`.
- **Sol**, in Codex: `spawn_agent` with `model` and `reasoning_effort`.

If a name is refused, use the closest model on offer and tell the user.
