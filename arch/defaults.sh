#!/usr/bin/env bash

set -euo pipefail
[[ $EUID -ne 0 ]] || { echo "Don't run this with sudo." >&2; exit 1; }

PKGS=(
  # basics
  zsh
)

# -Syu also updates the system, which avoids partial upgrades on Arch
sudo pacman -Syu --needed "${PKGS[@]}"

# zsh as the default shell
if [[ "$(getent passwd "$USER" | cut -d: -f7)" != */zsh ]]; then
  chsh -s /usr/bin/zsh
fi

echo "Arch setup done. Log out and back in."
