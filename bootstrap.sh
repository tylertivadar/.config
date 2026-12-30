#!/bin/sh
set -eu
repo=$(CDPATH= cd "$(dirname "$0")" && pwd -P)
config=${XDG_CONFIG_HOME:-"$HOME/.config"}
data=${XDG_DATA_HOME:-"$HOME/.local/share"}

# Check all destinations before linking anything.
for file in zsh tmux .zshenv; do
  src="$repo/$file"
  dst="$config/$file"
  if [ "$file" = .zshenv ]; then
    src="$repo/zsh/.zshenv"
    dst="$HOME/.zshenv"
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    [ "$dst" -ef "$src" ] || { echo "Existing $dst left untouched" >&2; exit 1; }
  fi
done

if [ "$(uname -s)" = Linux ]; then
  if ! command -v zsh >/dev/null || ! command -v tmux >/dev/null; then
    sudo apt-get update
    sudo apt-get install -y zsh tmux
  fi
  mkdir -p "$data"
  [ -r "$data/antidote-manager/antidote.zsh" ] ||
    git clone --depth 1 --branch v2.4.0 https://github.com/mattmc3/antidote.git "$data/antidote-manager"
  [ -x "$data/tpm/tpm" ] ||
    git clone --depth 1 --branch v3.1.0 https://github.com/tmux-plugins/tpm.git "$data/tpm"
fi

mkdir -p "$config"
for dir in zsh tmux; do
  [ -e "$config/$dir" ] || ln -s "$repo/$dir" "$config/$dir"
done
[ -e "$HOME/.zshenv" ] || ln -s "$config/zsh/.zshenv" "$HOME/.zshenv"
