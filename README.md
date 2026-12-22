# skills

Source of truth for my Claude setup: the skills, plus the Claude Code config that
loads them (settings, rules, agents, status line). Pushing to `master` publishes it.

## How it reaches Claude

| Where                               | Skills                     | Rules and subagent       |
| ----------------------------------- | -------------------------- | ------------------------ |
| **Claude Code, this machine**       | stow link, live on save    | stow link, live on save  |
| **claude.ai chat, Desktop, Cowork** | plugin, synced from GitHub | do not apply             |
| **Claude Code, cloud sessions**     | the same plugin            | the same plugin          |

### claude.ai

The repo is a plugin marketplace holding one plugin, itself. Once per account, at
[claude.ai/customize/plugins](https://claude.ai/customize/plugins): **Add → Add
marketplace**, `matheus-ft/skills`, turn on **Sync automatically**, then add the plugin.

- The manifests carry no `version` on purpose: with one, a push reaches nobody until the
  number changes.
- The account's plugins also sync down to Claude Code. `settings.json` turns this one off
  there (`skills@synced`), so the stowed copy is the only one on this machine.

### Cloud sessions

They never see `~/.claude`, so the plugin carries what it can of it:

- **Subagent:** `plugin.json` points at the one in `claude/`. Plugin agents get a prefix,
  so there it is `skills:general-purpose`, and adds to the built-in instead of replacing it.
  It names its own model and effort because `settings.json` does not reach cloud.
- **Rules:** a plugin cannot ship them, so [`hooks/cloud-rules.sh`](hooks/cloud-rules.sh)
  prints them into the session's context. Hook output is cut at 10,000 characters.

The main thread's model is whatever is picked for the session.

## The skills, and who wrote them

| Skill             | Taken from                                                                                       | Licence    |
| ----------------- | ------------------------------------------------------------------------------------------------ | ---------- |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/frontend-design)       | Apache 2.0 |
| `grill-me`        | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me) | MIT        |
| `grilling`        | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling) | MIT        |
| `handoff`         | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff)  | MIT        |
| `socratic-tutor`  | [janestreet/agent_skills](https://github.com/janestreet/agent_skills/tree/master/socratic-tutor) | MIT        |
| `unslop`          | [backnotprop/pstack](https://github.com/backnotprop/pstack/tree/main/skills/unslop) (disabled)   | MIT        |

Each carries its upstream licence file in its folder. They are taken verbatim and kept
current, as described in [Tracking upstream](#tracking-upstream).

## Layout

```
.claude-plugin/              makes the repo a plugin, and the marketplace that lists it
skills/<name>/SKILL.md       the skills themselves
disabled/<name>/SKILL.md     parked skills: kept and tracked, never loaded
hooks/                       hands the rules to cloud sessions
claude/.claude/              stow package for ~/.claude
claude/.claude/skills        link back to ./skills, so stow wires the skills too
claude/.claude/sync/         keeps this machine and the config repos in step (below)
upstream.sh, upstream.tsv    copied skills vs. their upstream repos, and the pins
.githooks/pre-commit         gitleaks: refuses a commit that carries a credential
.github/workflows/           gitleaks again as a backstop; upstream.sh weekly, as a PR
```

`skills/synced/` and `skills/.trash/` are not ours: Claude Code keeps its copy of the
account's own skills there, and the link routes them into this repo. Both are gitignored.

## Adding or editing a skill

Create `skills/<name>/SKILL.md` with a `name:` matching the folder and a `description:`
that says when to trigger. `claude plugin validate .` warns when a description is missing,
which otherwise fails silently. To switch a skill off everywhere, move its folder to
`disabled/`.

If it came from someone else, add it to the credits table above, add a line to
`upstream.tsv` with `-` as the commit, and run `./upstream.sh pull <name>`. Only copy what
its licence allows to be redistributed, since this repo is public: Anthropic's document
skills (`docx`, `pdf`, `pptx`, `xlsx`) are all rights reserved.

Chat runs skills without a working directory or a repo, and ignores
`disable-model-invocation` and `argument-hint`.

## Tracking upstream

```sh
./upstream.sh                  # report; exit 1 if any copied skill is behind
./upstream.sh pull grilling    # take upstream's latest for one (or all, with no name)
```

`upstream.tsv` pins the upstream commit each copied skill matches. The report lists, per
skill, the files upstream changed since that pin, and any local edits, which the next
pull overwrites; `git diff` shows what a pull brought in. A pull mirrors the whole
upstream folder, extras such as mattpocock's `agents/openai.yaml` (for OpenAI's agents)
included. A folder with no licence of its own also gets the repo's, so every copy
carries its notice.

`.github/workflows/upstream.yml` runs the report every Friday. While anything is behind
it keeps one PR open from the `upstream-updates` branch, rebuilt each week, and closes
it once all are current. It requests the owner's review on that PR: a bot's PR otherwise
reaches you only through repo watching, which is easy to have muted, while a review
request is a "participating" notification, so it emails and pushes to GitHub Mobile. The repo needs **Allow GitHub Actions to create and approve
pull requests** turned on under Settings → Actions → General.

## Staying in step

Changes flow both ways between this machine and GitHub, for this repo and `~/.dotfiles`
(listed in [`sync/repos`](claude/.claude/sync/repos)):

- **GitHub → machine.** Upstream skill updates arrive as the PR above. Once merged, the
  `SessionStart` hook ([`sync/sync.sh`](claude/.claude/sync/sync.sh)) fast-forwards each
  listed repo whose tree is clean and has nothing unpushed, at the start of the next
  session. Anything else is left alone.
- **Machine → GitHub.** Local edits are never pushed automatically, since both repos are
  public and pushing would skip the review. The status line shows each listed repo with
  anything pending, in every session: `dotfiles 3✎ 1↑ 2↓ #4` is uncommitted files,
  unpushed commits, commits not pulled, open PRs. Committing is then an ordinary request
  in a session opened in that repo.

The hook prints nothing except in a session started inside a listed repo, where it hands
Claude a summary. Elsewhere it runs in the background, so a session about something else
never hears about it.

## Claude Code config

Once per clone:

```sh
stow --dir ~/Projects/skills --target ~ claude
git config core.hooksPath .githooks   # needs gitleaks
```

Stow links each entry into the existing `~/.claude`, and refuses to replace a real
directory: move it aside first. Run it again after adding a top-level entry to `claude/.claude/`.

`rules/` replaces a `~/.claude/CLAUDE.md`: instructions every session loads, one file per
topic. They are not skills because a skill loads only when its description matches,
and these must shape every turn. [`models.md`](claude/.claude/rules/models.md) decides
how much effort goes where. The main thread's effort stays unset so the
model keeps its own default; `settings.json` fixes the model and default effort of subagents.

[`agents/general-purpose.md`](claude/.claude/agents/general-purpose.md) replaces the
built-in agent of that name. The built-in one starts with every connector, skill and rule
of the session, which costs far more than a typical task; ours starts with four tools and
its brief.

The status line needs `jq` and `git`; notes and a fixture preview in
[`claude/.claude/statusline/README.md`](claude/.claude/statusline/README.md).

Claude Code rewrites `settings.json` whenever you change a setting through `/config`. If
a write replaces it instead of following the link, the repo quietly stops tracking
reality. To check, and repair if needed:

```sh
test -L ~/.claude/settings.json || stow -R --dir ~/Projects/skills --target ~ claude
```

`Enter` in `/effort` or `/model` saves there too; `s` changes it for the session only.
