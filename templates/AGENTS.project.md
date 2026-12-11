# AGENTS.md

## Project

<What it is, one paragraph. Stack and versions. Layout. The command that runs it.
The command that tests it.>

## Business

<Who it is for. The single job it does. The invariant that must never break. Current
status. If the line is closed: why, and the bar for reopening — `do not reopen
without ...`.>

## Hard constraints (do not reintroduce)

- **<Claim.>** <The reason, one clause — the trap someone already paid for.>

## Git

- Check the branch before **any** git mutation, and again before commit and push.
- `main` is protected: branch → PR → checks green → merge commit. No squash.
- Branches: create, never delete.
- Agents stop at a local commit unless explicitly asked to push.
- Conventional Commits: `feat(scope): subject`; the body says why.

## PR checklist

- [ ] <The one command that must be green before review.>
- [ ] No secrets, tokens, home paths or real IDs in the diff.
- [ ] Regenerated artifacts committed in the same change, if any.

## Docs

- `README.md` carries install, run, usage. Rationale goes to `docs/`.
- Examples use placeholders.
