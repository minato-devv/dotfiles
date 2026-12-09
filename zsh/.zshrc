zmodload zsh/zprof

export HISTFILE="$XDG_STATE_HOME/zsh/history"
export CLICOLOR=1
export HISTSIZE=10000
export SAVEHIST=10000

setopt auto_cd
setopt auto_pushd
setopt glob_dots
setopt glob_subst
setopt extended_glob
setopt share_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt hist_no_store
setopt hist_find_no_dups
setopt interactive_comments
setopt prompt_subst

zmodload zsh/complist
autoload -Uz compinit && compinit -C -d "$XDG_CACHE_HOME/zsh/.zcompdump"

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
#zstyle ':completion:*:*:vim:*' file-patterns '*(-.):regular-files'

#for i in $ZDOTDIR/functions/*(.N:t); do autoload -Uz $i; done
for i in $ZDOTDIR/conf.d/*(.N); do source $i; done

hash -d v=/Volumes
hash -d z=$ZDOTDIR
hash -d l=$HOME/Downloads
hash -d d=$HOME/Documents
hash -d g=$HOME/git
hash -d k=$HOME/Desktop
hash -d c=$HOME/git/dotfiles

bindkey -e

#zprof
