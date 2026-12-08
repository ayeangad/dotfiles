#!/usr/bin/env bash
# Symlink these dotfiles into place. Anything already there is moved to
# ~/.dotfiles-backup/<timestamp>/ first, so nothing is ever overwritten.
#
#   ./install.sh            link configs (Linux or macOS, auto-detected)
#   ./install.sh --deps     also install oh-my-zsh + zsh plugins (and Brewfile on macOS)
set -euo pipefail

DOT="$(cd "$(dirname "$0")" && pwd)"
OS="$(uname -s)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

link() {
  local src="$DOT/$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok       $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local rel="${dst#"$HOME"/}"
    mkdir -p "$BACKUP/$(dirname "$rel")"
    mv "$dst" "$BACKUP/$rel"
    echo "backup   $dst -> $BACKUP/$rel"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "linked   $dst"
}

install_deps() {
  if [ "$OS" = "Darwin" ]; then
    if ! command -v brew >/dev/null; then
      echo "Install Homebrew first: https://brew.sh" >&2
      exit 1
    fi
    brew bundle --file="$DOT/macos/Brewfile"
    mkdir -p "$HOME/.nvm"
  fi
  [ -d "$HOME/.oh-my-zsh" ] || git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
  local plugins="$HOME/.oh-my-zsh/custom/plugins"
  [ -d "$plugins/zsh-syntax-highlighting" ] || git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$plugins/zsh-syntax-highlighting"
  [ -d "$HOME/.zsh-autosuggestions" ] || git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions.git "$HOME/.zsh-autosuggestions"
}

[ "${1:-}" = "--deps" ] && install_deps

# Shared: Linux + macOS
link zsh/.zshrc         "$HOME/.zshrc"
link tmux/tmux.conf     "$HOME/.tmux.conf"
link ghostty            "$HOME/.config/ghostty"
link nvim               "$HOME/.config/nvim"
link git/gitconfig      "$HOME/.gitconfig"
link btop/btop.conf     "$HOME/.config/btop/btop.conf"

case "$OS" in
  Linux)
    link i3               "$HOME/.config/i3"
    link i3status         "$HOME/.config/i3status"
    link rofi             "$HOME/.config/rofi"
    link x11/xinitrc      "$HOME/.xinitrc"
    if command -v keyd >/dev/null && ! cmp -s "$DOT/keyd/default.conf" /etc/keyd/default.conf 2>/dev/null; then
      echo "keyd config differs; installing (needs sudo)"
      sudo install -Dm644 "$DOT/keyd/default.conf" /etc/keyd/default.conf
      sudo systemctl enable --now keyd && sudo keyd reload
    fi
    ;;
  Darwin)
    link macos/aerospace.toml "$HOME/.aerospace.toml"
    link macos/karabiner      "$HOME/.config/karabiner"
    # Retina screens need a bigger font than the Linux laptop; Option acts as Alt for tmux/nvim
    if [ ! -f "$DOT/ghostty/config.local" ]; then
      printf 'font-size = 14\nmacos-option-as-alt = true\n' > "$DOT/ghostty/config.local"
      echo "created  ghostty/config.local (macOS overrides)"
    fi
    ;;
esac

[ -d "$BACKUP" ] && echo "Old files saved in $BACKUP"
echo "Done. Open a new shell (or run: tmux source ~/.tmux.conf)."
