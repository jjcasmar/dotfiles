#!/bin/sh
set -e

repo="$(cd "$(dirname "$0")/../.." && pwd)"

git --git-dir="$repo/.git" --work-tree="$HOME" checkout -f
git --git-dir="$repo/.git" config status.showUntrackedFiles no

if [ ! -x "$HOME/.local/bin/starship" ] && ! command -v starship >/dev/null 2>&1; then
  mkdir -p "$HOME/.local/bin"
  curl -sS https://starship.rs/install.sh | POSIXLY_CORRECT=1 sh -s -- -y -b "$HOME/.local/bin"
fi
