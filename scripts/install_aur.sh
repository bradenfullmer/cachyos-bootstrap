#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-core}"
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
AUR_DIR="$BASE_DIR/aur"

install_list() {
  local file="$1"
  [[ -f "$file" ]] || return
  echo "==> Installing AUR packages from $(basename "$file")"
  paru -S --needed --noconfirm $(<"$file")
}

install_list "$AUR_DIR/core.txt"

case "$MODE" in
  optional)
    install_list "$AUR_DIR/optional.txt"
    ;;
  gaming)
    install_list "$AUR_DIR/gaming.txt"
    ;;
  all)
    install_list "$AUR_DIR/optional.txt"
    install_list "$AUR_DIR/gaming.txt"
    ;;
esac
