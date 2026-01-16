#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-core}"   # core | optional | gaming | all

echo "==> Bootstrap mode: $MODE"

# Base tools
sudo pacman -Syu --needed git base-devel curl

# Install paru if missing
if ! command -v paru >/dev/null 2>&1; then
  git clone https://aur.archlinux.org/paru.git /tmp/paru
  (cd /tmp/paru && makepkg -si --noconfirm)
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$SCRIPT_DIR/scripts/install_pacman.sh" "$MODE"
"$SCRIPT_DIR/scripts/install_aur.sh" "$MODE"

echo "==> Bootstrap complete"
