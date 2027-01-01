# ~/.zshrc.os : macOS only

# Homebrew (also sets up its completions)
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)
export HOMEBREW_NO_EMOJI=1
export HOMEBREW_NO_ENV_HINTS=1

alias bsl='brew services list'
alias bup='brew update && brew upgrade && brew cleanup'
alias bstart='brew services start'
alias bstop='brew services stop'

# Clipboard
alias copy='pbcopy'
alias past='pbpaste'

# Local network
alias loip='ipconfig getifaddr en0'
alias loipa='ifconfig | grep "inet "'

# Extras
[[ -f ~/dev/function/aliases.sh ]] && source ~/dev/function/aliases.sh
[[ -f $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# export STARSHIP_CONFIG=~/.config/starship/starship.toml
# eval "$(starship init zsh)"
