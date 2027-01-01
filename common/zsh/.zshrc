# ~/.zshrc : shared by macOS and Arch
# System-specific lines live in ~/.zshrc.os

# ── Environment ──────────────────────────────
export LANG=en_US.UTF-8
export EDITOR='vim'
export GPG_TTY=$(tty)          # lets GPG ask for a passphrase in the terminal
PATH=$PATH:$HOME/.bin
fpath=("$HOME/.zsh/completions" $fpath)

# fzf
export FZF_DEFAULT_COMMAND="fd --type file --follow --hidden --no-ignore --strip-cwd-prefix --exclude .git"
export FZF_COMPLETION_OPTS='--border --info=inline'

# ── System-specific (must load before compinit) ──
[[ -f ~/.zshrc.os ]] && source ~/.zshrc.os

# ── Completion ───────────────────────────────
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'

# ── Keys ─────────────────────────────────────
bindkey -v                     # vi mode
bindkey ' ' magic-space        # expand !! and friends on space
setopt correct                 # offer to fix mistyped commands

# ── History ──────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000
setopt share_history hist_ignore_space hist_ignore_all_dups

# ── Navigation and files ─────────────────────
alias l='ls -F'
alias ll='ls -lha'
alias ..='cd ..'
alias .2='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias lsc='ls -l | wc -l'      # rough file count
alias grep='grep --color=auto'

# ── Tools ────────────────────────────────────
alias v='nvim'
alias m='make'
alias note='$EDITOR ~/Documents/notion/note.md'
alias zconf='$EDITOR ~/.zshrc'
alias myip='curl ifconfig.me; echo'

# pick a file with a preview, open it in nvim
ff() {
  local file
  file=$(fzf --preview 'cat -n {}') && nvim "$file"
}

# ── Docker ───────────────────────────────────
alias dps='docker ps'
alias dimg='docker images'
alias ddr='ddev drush'
alias dlz='lazydocker'
alias dc='docker compose'
alias dcp='docker compose --profile'

# ── Git ──────────────────────────────────────
alias ga='git add --patch'
alias ggl='git pull'
alias ggp='git push'
alias gc='git commit'
alias gd='git diff'
alias gst='git status --short'
alias glo='git log --graph --oneline --decorate'
alias gla='git log --all --graph'
alias glp="git log --all --graph --pretty=format:'%C(yellow)%h %C(white) %an %ar%C(auto) %D%n%s%n'"
alias glz='lazygit'

# ── Extras ───────────────────────────────────
[[ -f ~/.zsh/functions.zsh ]] && source ~/.zsh/functions.zsh
# eval "$(atuin init zsh --disable-up-arrow)"
# eval "$(zoxide init zsh)"
