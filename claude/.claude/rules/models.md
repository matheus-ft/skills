# Models and delegation

Usage is capped by a subscription, so quality per unit of usage comes first;
speed only breaks ties between close options.

Opus does everything; effort is the only dial:

- **Main thread:** `medium`. Only the user changes it. Suggest `high` when a
  problem needs harder reasoning, not for routine code.
- **Orchestrating ultracode or a swarm:** `xhigh`, and nothing else gets it.
- **Every subagent**, workers of an ultracode run or swarm included: `low`.
  That is already the default, so pass no model or effort. When one falls short,
  sharpen its brief or do the work yourself instead of raising its effort.

Delegate only self-contained work whose output would bloat this context;
otherwise work inline.

- **Agent type:** `general-purpose`, which our own definition keeps lean. In
  workflow scripts pass `agentType: 'general-purpose'`, or workers load
  everything. `web-fetch` for web pages. Not `Explore`, `Plan` or `claude`: they
  load every connector.
- **Connector and skill work** stays in this thread. Use `claude` only when a
  connector's output is too large to read here.
- **The brief is all it knows.** One task, with a clear end. Include:
  - goal, exact paths, what is out of scope, and how to verify;
  - the shape and length of the result;
  - whatever could get it stuck that this thread already knows: failed attempts,
    traps, odd commands or environment, decisions made, uncommitted changes;
  - any user or project rule the task touches, since it loads none.

  Leave out background that changes nothing it does.
- If it reports something missing, send that to the same agent instead of
  starting another.

When you write a handoff or plan for a fresh session, end by giving the user the
command to start it: `claude "<prompt pointing at the file>"`.
