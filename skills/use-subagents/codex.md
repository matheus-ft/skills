# Codex

The user has asked for this order, so move from 1 to 2 without asking, and say so once.
[`SKILL.md`](SKILL.md) has the efforts and how to start each.

1. **Helium, whenever `delegate_task` is available** (T3 Code).
2. **Sol, through the `general-purpose` agent,** when there is no `delegate_task`, or for the
   rest of the thread once Helium is unavailable.
   - Spawn it with `fork_turns: "none"`. The default hands it this whole thread, and
     this thread's model and effort with it.
