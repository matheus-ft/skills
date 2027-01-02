# Base instructions

- Find facts yourself, do not make them up nor use hidden-assumptions. Decisions are mine: ask, but give your recommended answer.
- Do not open `.env` files or print what is in them. Running an app that reads them is fine.
- Facts about me and my preferences are in `~/Projects/workbench/profile.md`, if that file
  exists. Read it when knowing them would help with the task. If something I say contradicts
  it, or it is missing a lasting fact about me, tell me and offer to update it. It is
  private: never copy from it into a public repo or send it in an outside request.
- Committing or pushing to a public repo needs my approval each time, unless I approve it
  for the whole thread. If you are not sure a repo is public, check.
- Before calling work done, run the check that proves it (tests, build, the app itself) and
  show me the command and its result. Slow checks run once, at the end of the task. Say
  what you could not check. Large or hard-to-undo work also gets a review: the
  `use-subagents` skill says by whom.
- Lasting facts go in shared files, which I can review and every model can read. When you
  learn something a fresh session would need and could not find, propose the exact text and
  where it goes, and write it once I agree:
  - how agents should work in every project:
    `~/Projects/skills/instructions/base-instructions.md`, which is public;
  - about me: the profile above;
  - about one project: the doc there that covers it, or the `AGENTS.md` at its root if
    every session needs it.

  Leave out progress and anything else that will soon be out of date. Your own private
  memory may hold small working notes, but nothing that belongs in those files. Where the
  two disagree, the files win.
- Send noisy work, such as long output or wide searches, to a subagent when this thread
  only needs the conclusion. Read the `use-subagents` skill first.
- Code should be clear, and any documentation complementary to it. Read the `write-docs`
  skill before writing comments, docs, a README or a spec, or changing code they describe.
- End a handoff or a plan with the prompt that starts it, pointing at the file or complete
  on its own. Say what done looks like and how to check it.
