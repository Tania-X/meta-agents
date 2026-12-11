#!/bin/sh
# Install the global contract into this machine.
# Symlinks are preferred over copies so one edit lands everywhere at once.
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dsh_home=${DSH_HOME:-$HOME/.dsh}
force=0
[ "${1:-}" = "--force" ] && force=1

link() {
  src=$1
  dst=$2
  if [ -L "$dst" ]; then
    rm -- "$dst"
  elif [ -e "$dst" ]; then
    if [ "$force" -eq 0 ]; then
      printf 'skip  %s (regular file; rerun with --force)\n' "$dst"
      return 0
    fi
    rm -- "$dst"
  fi
  mkdir -p -- "$(dirname -- "$dst")"
  ln -s -- "$src" "$dst"
  printf 'link  %s -> %s\n' "$dst" "$src"
}

mkdir -p -- "$dsh_home"
link "$repo_dir/AGENTS.md" "$dsh_home/AGENTS.md"

# Seed memory once; never overwrite what a person has written.
if [ ! -e "$dsh_home/MEMORY.md" ]; then
  cp -- "$repo_dir/templates/MEMORY.md" "$dsh_home/MEMORY.md"
  printf 'seed  %s\n' "$dsh_home/MEMORY.md"
else
  printf 'keep  %s\n' "$dsh_home/MEMORY.md"
fi

# Optional companions, only where the tool already exists.
[ -d "$HOME/.claude" ] && link "$repo_dir/AGENTS.md" "$HOME/.claude/CLAUDE.md"
[ -d "$HOME/.codex" ] && link "$repo_dir/AGENTS.md" "$HOME/.codex/AGENTS.md"

printf '\nTo scaffold a new project:\n'
printf '  cp %s/templates/AGENTS.project.md <project>/AGENTS.md\n' "$repo_dir"
