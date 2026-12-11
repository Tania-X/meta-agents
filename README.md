# meta-agents

The contract I give coding agents, plus the templates I want them to follow.

One file is loaded at the start of every session and states how work is done:
verification, git, PRs, writing, reporting. The rest turns that contract into a
scaffold for new projects.

## What is here

| Path | Role |
|---|---|
| `AGENTS.md` | The global working contract. Symlinked to `~/.dsh/AGENTS.md`, so it is in every session. |
| `PROJECT-CONSTRAINTS.md` | The deeper rationale — why the contract exists, learned the hard way. `PROJECT-CONSTRAINTS.zh.md` is the Chinese companion for humans; agents read the English file. |
| `templates/AGENTS.project.md` | Skeleton for a new project's own `AGENTS.md`. |
| `templates/MEMORY.md` | Skeleton for personal memory; seeded once, never overwritten. |
| `scripts/install.sh` | Symlinks the contract into the agent homes on this machine. |

## Install

```sh
git clone git@github.com:<owner>/meta-agents.git
cd meta-agents
./scripts/install.sh
```

It links `~/.dsh/AGENTS.md`, and `~/.claude/CLAUDE.md` / `~/.codex/AGENTS.md` when
those tools exist. Existing regular files are left alone unless `--force` is passed.
`~/.dsh/MEMORY.md` is created from the template only if it does not exist yet.

## Start a project

```sh
cp templates/AGENTS.project.md <project>/AGENTS.md
```

Fill **Business** and the invariant before the first file of code. A project that
needs a different rule writes the exception there, with its reason; silently
dropping a rule is not an override.

## Change the contract

Edit `AGENTS.md`, commit, and any machine running the symlink picks it up on its next
session — no reinstall. The commit message is where the reasoning goes; the file
describes the present state only.

## Layout principle

One source of truth per rule. A project overrides by writing an exception, never by
copying the contract and editing it.
