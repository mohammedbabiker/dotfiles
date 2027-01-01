# ~/.zshrc.os : Arch only

# Services and disk use
alias rns='systemctl --type=service --state=running'
alias cache='du -sh ~/.cache /var/cache/pacman/pkg'

# Clipboard (Wayland, needs wl-clipboard)
alias copy='wl-copy'
alias past='wl-paste'

# Local network
alias loip="ip -4 -o addr show scope global | awk '{print \$4}'"
alias loipa='ip -brief addr'

# Prompt
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init zsh)"
