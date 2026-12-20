#Disable history
unset HISTFILE

#Set keymap to emacs
bindkey -e

#Some sensible aliases
alias ls='ls -lFA'
alias -s git='git clone'
function mkcd {
    mkdir -p "$1" && cd "$1"
}
alias gcm='git commit -m'
alias gs='git status'
