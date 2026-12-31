#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/.dotfiles"
HOME_PKGS=(git zsh vim shell docker brew bin) # Packages whose files belong directly in ~/
SKIP_PKGS=(assets)       # Repo folders that should never be symlinked

in_list() {
    local item="$1"; shift
    for x in "$@"; do [[ "$x" == "$item" ]] && return 0; done
    return 1
}

stow_dir() {
    local dir="$1"
    [ -d "$dir" ] || return 0
    for pkg_path in "$dir"/*/; do
        [ -d "$pkg_path" ] || continue
        local pkg
        pkg="$(basename "$pkg_path")"

        if in_list "$pkg" "${SKIP_PKGS[@]}"; then
            continue
        elif in_list "$pkg" "${HOME_PKGS[@]}"; then
            stow -R -v -d "$dir" -t "$HOME" "$pkg"
        else
            mkdir -p "$HOME/.config/$pkg"
            stow -R -v -d "$dir" -t "$HOME/.config/$pkg" "$pkg"
        fi
    done
}

# 1. Shared configs
stow_dir "$DOTFILES/common"

# 2. OS-specific configs
case "$(uname -s)" in
    Darwin) stow_dir "$DOTFILES/macos" ;;
    Linux)  stow_dir "$DOTFILES/arch" ;;
    *)      echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

git -C "$DOTFILES" config core.hooksPath .githooks
