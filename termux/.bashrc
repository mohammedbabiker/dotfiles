export GPG_TTY=$(tty)

# Load the bash-completion framework
if [ -f /data/data/com.termux/files/usr/share/bash-completion/bash_completion ]; then
  . /data/data/com.termux/files/usr/share/bash-completion/bash_completion
fi

# Load pass completion explicitly (in case it isn't auto-discovered)
if [ -f /data/data/com.termux/files/usr/share/bash-completion/completions/pass ]; then
  . /data/data/com.termux/files/usr/share/bash-completion/completions/pass
fi

source ~/.function/otp.sh

alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias c="clear"
alias ls="ls --color=auto"
alias ll="ls -la"
alias la="ls -A"

alias src="source ~/.bashrc"
alias ebf="nano ~/.bashrc"

alias gs='git status'
alias gl='git pull origin master'
alias gp='git push origin master'
alias glg='git log --oneline --graph --decorate'

alias pkgup="pkg update && pkg upgrade -y"
alias pkgin="pkg install"
alias pkgrm="pkg uninstall"
alias pkgsearch="pkg search"

# Fast system clean up
alias clean="pkg clean && apt autoremove -y"

# Quick exit shortcut
alias q="exit"

# Show public IP address instantly and local
alias myip="curl ifconfig.me; echo"
alias loip='ifconfig | grep "inet "'
alias loipa="ifconfig | awk 'NR==6 { print $2 }'"

# Spin up a quick Python web server in the current directory on port 8080
alias serv='python3 -m http.server 8080'

