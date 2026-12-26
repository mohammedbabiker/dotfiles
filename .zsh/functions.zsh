# Create a directory and immediately cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Open current directory (or given path) in macOS Finder
o() {
    open "${1:-.}"
}

# Create/activate a Python virtual environment and upgrade pip
venv() {
    local dir="${1:-venv}"

    if [[ ! -d "$dir" ]]; then
        python3 -m venv "$dir" || return 1
    fi

    source "$dir/bin/activate" || return 1
    python3 -m pip install --upgrade pip >/dev/null 2>&1
}

# Auto-activate .venv or venv when cd-ing into a project
autoload -Uz add-zsh-hook

_auto_venv() {
    local venv_dir=""
    if [[ -d ".venv/bin" ]]; then
        venv_dir=".venv"
    elif [[ -d "venv/bin" ]]; then
        venv_dir="venv"
    fi

    if [[ -n "$venv_dir" && "$VIRTUAL_ENV" != "$PWD/$venv_dir" ]]; then
        source "$venv_dir/bin/activate"
    elif [[ -z "$venv_dir" && -n "$VIRTUAL_ENV" ]]; then
        deactivate 2>/dev/null || true
    fi
}

add-zsh-hook chpwd _auto_venv

