#!/bin/sh
set -eu
cd "$HOME"
target=.config/zsh/.zshenv
[ -f "$target" ] || { echo "Missing $target" >&2; exit 1; }
if [ -L .zshenv ] && [ "$(readlink .zshenv)" = "$target" ]; then
  exit 0
fi
if [ -e .zshenv ] || [ -L .zshenv ]; then
  echo "Existing ~/.zshenv left untouched" >&2
  exit 1
fi
ln -s "$target" .zshenv
