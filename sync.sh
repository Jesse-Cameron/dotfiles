#!/usr/bin/env bash

set -ex

stow -vv p10k
stow -vv tmux
stow -vv aliases
stow -vv --adopt git
if [ ! -d "$HOME"/.scripts ]; then
  mkdir "$HOME"/.scripts;
fi
stow -vv --target="$HOME"/.scripts scripts  
stow -vv zsh
if [ ! -d "$HOME"/.config/ghostty ]; then
  mkdir "$HOME"/.config/ghostty;
fi
stow -vv --adopt --target="$HOME"/.config/ghostty/ ghostty
