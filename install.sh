#!/usr/bin/env bash
set -e

DOTFILES="$HOME/dotfiles"

ln -sf "$DOTFILES/.zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES/.vimrc" "$HOME/.vimrc"

echo "Dotfiles installed."
