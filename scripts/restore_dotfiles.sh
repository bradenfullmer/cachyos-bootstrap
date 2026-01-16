#!/usr/bin/env bash
set -e

DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=false


if [ ! -d "$DOTFILES_DIR" ]; then
  echo "Dotfiles repo not found at $DOTFILES_DIR"
  echo "Clone it first:"
  echo "  git clone git@github.com:you/dotfiles.git $DOTFILES_DIR"
  exit 1
fi

echo "Backing up existing files to $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

link() {
  src="$DOTFILES_DIR/$1"
  dest="$HOME/$1"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$(dirname "$BACKUP_DIR/$1")"
    $DRY_RUN || mv "$dest" "$BACKUP_DIR/$1"
  fi

  mkdir -p "$(dirname "$dest")"
  $DRY_RUN || ln -s "$src" "$dest"
}

# --------------------
# Config
# --------------------
link ".config/alacritty"
link ".config/fish"
link ".config/gtk-3.0"
link ".config/gtk-4.0"
link ".config/nvim"

# KDE core configs
link ".config/kdeglobals"
link ".config/kwinrc"

# --------------------
# Local share (themes / visuals only)
# --------------------
link ".local/share/color-schemes"
link ".local/share/icons"
link ".local/share/wallpapers"
link ".local/share/aurorae"
link ".local/share/plasma"

echo "Dotfiles restored successfully."
echo "A reboot or logout/login is recommended for KDE."
