#!/bin/sh
set -e

repo="$(cd "$(dirname "$0")/../.." && pwd)"

git --git-dir="$repo/.git" --work-tree="$HOME" checkout -f
git --git-dir="$repo/.git" config status.showUntrackedFiles no

# oh-my-tmux installed under XDG reads ~/.config/tmux/tmux.conf.local, not ~/.tmux.conf.local
if [ -e "$HOME/.config/tmux/tmux.conf" ] && [ ! -L "$HOME/.config/tmux/tmux.conf.local" ]; then
  if [ -e "$HOME/.config/tmux/tmux.conf.local" ]; then
    mv "$HOME/.config/tmux/tmux.conf.local" "$HOME/.config/tmux/tmux.conf.local.bak"
  fi
  ln -s "$HOME/.tmux.conf.local" "$HOME/.config/tmux/tmux.conf.local"
fi

if [ ! -x "$HOME/.local/bin/starship" ] && ! command -v starship >/dev/null 2>&1; then
  mkdir -p "$HOME/.local/bin"
  curl -sS https://starship.rs/install.sh | POSIXLY_CORRECT=1 sh -s -- -y -b "$HOME/.local/bin"
fi
