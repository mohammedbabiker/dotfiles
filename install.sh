#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/.dotfiles"
HOME_PKGS=(git zsh vim shell docker brew bin) # Packages whose files belong directly in ~/
SKIP_PKGS=(assets) # Repo folders that should never be symlinked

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

if [[ "$(uname -s)" == Linux && "${1:-}" == "--defaults" ]]; then
    bash "$DOTFILES/arch/defaults.sh"
fi

# 1. Shared configs
stow_dir "$DOTFILES/common"

# 2. OS-specific configs
case "$(uname -s)" in
    Darwin) stow_dir "$DOTFILES/macos"
    if [[ "${1:-}" == "--defaults" ]]; then
            bash "$DOTFILES/macos/defaults.sh"
    else
            REMIND_DEFAULTS=1
    fi
    ;;
    Linux)  stow_dir "$DOTFILES/arch"
    [[ "${1:-}" == "--defaults" ]] || REMIND_DEFAULTS=1
    ;;
    *)      echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

git -C "$DOTFILES" config core.hooksPath .githooks

if [[ "${REMIND_DEFAULTS:-0}" == 1 ]]; then
    printf '\n\033[1;33m System defaults were NOT applied.\033[0m\n'
    printf 'To apply them, run: bash "%s" --defaults\n' "$0"
fi
