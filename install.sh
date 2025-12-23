#!/usr/bin/env bash
set -e

DOTFILES="$HOME/dotfiles"

OS="$(uname -s)"

ln -sf "$DOTFILES/zsh/zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES/vim/vimrc" "$HOME/.vimrc"

if [[ "$OS" == "Darwin" ]]; then
  ln -sf "$DOTFILES/zsh/mac.zsh" "$HOME/.zshrc.os"
elif [[ "$OS" == "Linux" ]]; then
  ln -sf "$DOTFILES/zsh/linux.zsh" "$HOME/.zshrc.os"
fi

echo "Dotfiles installed for $OS"

