# Antigravity

- Always pass `Model: "Gemini Helium (Medium)"` to `invoke_subagent`. This is the user's
  explicit request. Without it the subagent runs at this thread's effort, which uses up the
  weekly allowance faster.
- Not `flash`: it picks Hydrogen, the previous generation.
- `research` for tasks that only read, `self` for the rest.
