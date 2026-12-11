# AGENTS.md

Working contract for agent-assisted projects in this workspace. A project's own
`AGENTS.md` wins on specifics and must state the exception it makes; silently
omitting a rule here is not an override.

## Project brief

Every project `AGENTS.md`, under one page: **Project** (what it is, stack, layout,
run command, test command), **Business** (user, single job, the invariant that must
never break, status — a closed line states why and the bar for reopening), then
**Hard constraints** (bold claim plus the reason it exists), then the sections below.

## New project

Bootstrap in this order; no product code before step 3 is written.

1. `README.md` — what it is, how to run, how to uninstall.
2. `AGENTS.md` in the Project brief shape above; **Business** and the invariant
   come before the first file of code.
3. Branch protection on `main`. The bootstrap commit may land directly; nothing after.
4. `.gitignore`, `LICENSE`, `docs/` for decisions.
5. CI runs the same command you ran locally — one job, no aspirational jobs.

## Contract before code

- Longer than a day → one page first: user, single job, 3–5 manual acceptance
  scenarios, non-goals, environment facts, how it ships and uninstalls. No page, no
  code; requirements change → edit the page, then the code, then re-run the scenarios.
- Unverifiable requirements (look, feel) → throwaway prototype first. Words never
  converge on taste.
- Write the "not doing" list down. Full rationale: `PROJECT-CONSTRAINTS.md`.

## Hard constraints (do not reintroduce)

- **Never report done or verified without the command and its output.**
- **Verify the artifact, not the edit.** Patched source, stale build and cached
  binary look identical from the diff.
- **Every check must answer: if this were broken, how would it fire?** A poller that
  turns "cannot reach" into "all good" is a false negative with a timestamp.
- **Break each new guard once and watch the test go red.**
- **Numbers need provenance** — derived and written down, or configurable.
- **Fix the cause.** A salvage path alone is not a fix; then grep the repo for the
  whole bug class.
- **Machine-facing names beat human labels.** A model reads the JSON without your
  UI copy.
- **Measure layout before changing CSS.** `getBoundingClientRect` names the property
  that is lying; screenshots do not.
- **No secrets in any artifact** — diff, logs, commits, screenshots, issues, memory
  or chat. Reference a credential by name.
- **No silent guessing, no invented direction.** Never guess intent, visibility or
  retries, and never widen scope: ask, and list every file touched outside the task.

## Repositories

- Prefer **SSH** remotes (`git@github.com:<owner>/<repo>.git`). Never embed a token
  in a remote URL or leave one in `.git/config`.
- A token found in the workspace is a liability: treat it as dead until an API call
  proves otherwise, and never build a script on it.
- No credentials in the workspace as plaintext. If one is already there, do not copy
  its value anywhere — not even into memory files.

## Git

- Check the branch before **any** git mutation, and again before commit and push.
- Default: `feat/*` `fix/*` `chore/*` → push → PR → checks green → merge commit. No
  squash unless the project documents it.
- `main` is protected. Two exceptions only: bootstrapping a brand-new repo (first
  commit and push), and a project whose own `AGENTS.md` says otherwise — then the
  self-check is the only review a change ever gets.
- Branches: create, never delete — including `feat/*` after merge.
- Agents stop at a local commit unless explicitly asked to push.
- Never amend, rebase or force-push a branch you did not create this session; never
  on `main`.
- After pushing, confirm the PR head SHA moved. `git push origin <branch>` pushes the
  local ref, which is not necessarily `HEAD`.
- Conventional Commits: `feat(scope): subject`; the body says why.

## Writing code and docs

- **Write the present, not the change.** No "previously", "now uses", "changed from",
  "improves X" in code, comments, README or docs — the reader meets the current state
  as the only one. Why it changed belongs in the commit message and the PR.
- Comments explain why a line exists, one or two lines, in the language of the
  surrounding code.
- `README.md` carries install, run, usage. Design rationale goes to `docs/`.
- Examples use placeholders — never real paths, hosts, IDs or personal data.
- Exception: `CHANGELOG` and migration guides, where the change itself is the subject.

## PR checklist

- [ ] Tests and CI pass locally with the same command CI runs. A green suite right
      after a rule change is suspicious, not reassuring.
- [ ] One concern per PR; no drive-by refactors, no reformatting untouched files.
- [ ] Regenerated artifacts committed in the same change (OpenAPI, fixtures,
      screenshots).
- [ ] UI change: before/after screenshots in the PR, measurements for alignment claims.
- [ ] No secrets, tokens, home paths or real IDs in the diff.
- [ ] Changed decision → doc changed in the same PR.
- [ ] AI review: severity ≥ 4 → fix and re-push; below → stop and ask.

## Memory

- Read `~/.dsh/MEMORY.md` when work depends on who the user is or what was decided.
- A durable fact stated → propose and write it the same turn, date-stamped.
- Never delete an entry you disagree with — ask first.

## Reporting

Close with: files changed, evidence (command + result), open items, the one decision
the human must make. No narration of intent.
