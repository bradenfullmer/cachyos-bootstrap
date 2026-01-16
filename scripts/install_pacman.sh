#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-core}"
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PKG_DIR="$BASE_DIR/packages"

install_list() {
  local file="$1"
  [[ -f "$file" ]] || return
  echo "==> Installing pacman packages from $(basename "$file")"
  sudo pacman -S --needed --noconfirm $(<"$file")
}

install_list "$PKG_DIR/core.txt"

case "$MODE" in
  optional)
    install_list "$PKG_DIR/optional.txt"
    ;;
  gaming)
    install_list "$PKG_DIR/gaming.txt"
    ;;
  all)
    install_list "$PKG_DIR/optional.txt"
    install_list "$PKG_DIR/gaming.txt"
    ;;
esac
