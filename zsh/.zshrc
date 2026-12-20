#Profiling module for performance optimization
#zmodload zsh/zprof

unset HISTFILE
#Comment above and uncomment below if history is needed
#export HISTFILE="$XDG_STATE_HOME/zsh/history"
#export HISTSIZE=10000
#export SAVEHIST=10000

#setopt share_history
#setopt hist_ignore_dups
#setopt hist_ignore_space
#setopt hist_no_store
#setopt hist_find_no_dups

#Enable color, set it to anything
export CLICOLOR=1

#Quicker directory changes
setopt auto_cd

#Enable matching dotfiles and directories with * wildcards
setopt glob_dots

#Advanced globbing syntax
setopt extended_glob

#Enable comments in interactive shell
setopt interactive_comments

#Prompt string undergoes all expansion
setopt prompt_subst

#Module that provides extensions for completion listings customized through menu-select
zmodload zsh/complist
#Loads completion system with dumpfile location and skip completion files change check
autoload -Uz compinit && compinit -C -d "$XDG_CACHE_HOME/zsh/.zcompdump"

#Completion customization
zstyle ':completion:*' menu select
zstyle ':completion:*' file-list all
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' verbose true
zstyle ':completion:*' rehash true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%S%d (%n)%s'
zstyle ':completion:*' file-sort access
zstyle ':completion:*' completer _expand_alias _complete _approximate

#Declare hashes for directory naming shortcuts
hash -d z=$ZDOTDIR
hash -d l=$HOME/Downloads
hash -d d=$HOME/Documents
hash -d g=$HOME/git
hash -d k=$HOME/Desktop

#Use emacs keymap
bindkey -e

#Some sensible aliases
alias ls='ls -lFA'
alias -s git='git clone'
function mkcd {
    mkdir -p "$1" && cd "$1"
}
alias gcm='git commit -m'
alias gs='git status'

#More aliases
for i in zsh/*(.DN); do source "$i"; done
