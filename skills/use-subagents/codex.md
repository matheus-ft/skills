# Codex

The user has asked for this order, so move from 1 to 2 without asking, and say so once.
Use the normal effort unless the user asks for high.

| | Normal | High |
|---|---|---|
| 1. Helium, `thought_level` | `medium` | `high` |
| 2. Sol, `reasoning_effort` | `low` | `medium` |

1. **Helium, whenever `delegate_task` is available** (T3 Code). Pass this `target`, with the
   effort from the table:
   `{"providerInstanceId": "antigravity", "model": "gemini-helium", "options": {"thought_level": "medium"}}`.
2. **Sol, through the `general-purpose` agent,** when there is no `delegate_task`, or for the
   rest of the thread once Helium is unavailable or fails with a usage limit.
   - Its file sets the model. Always pass `reasoning_effort`.
   - Spawn it with `fork_turns: "none"`. The default hands it this whole thread, and
     this thread's model and effort with it.
