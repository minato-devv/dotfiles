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

autoload -Uz add-zsh-hook

#autoload -Uz vcs_info
#add-zsh-hook precmd vcs_info

#zstyle ':vcs_info:*' enable git
#zstyle ':vcs_info:*' check-for-changes true
#zstyle ':vcs_info:*' unstagedstr ' *'
#zstyle ':vcs_info:*' stagedstr '+'
#zstyle ':vcs_info:git:*' formats ' [%b%u%c]'
#export PROMPT='%~${vcs_info_msg_0_} %# '

git_branch() {
    GIT_BRANCH=""
    local d="$PWD"

    while [[ -n "$d" ]]; do
        if [[ -f "$d/.git/HEAD" ]]; then
            local head=$(<"$d/.git/HEAD")
            if [[ $head == ref:\ refs/heads/* ]]; then
                GIT_BRANCH=" (${head#ref: refs/heads/})"
            else
                GIT_BRANCH=" (${head:0:7})"
            fi

            local GIT_CHANGES=""

            if ! command git diff-index --no-ext-diff --quiet --cached HEAD 2>/dev/null; then
                GIT_CHANGES="${GIT_CHANGES}+"
            fi

            if ! command git diff-files --no-ext-diff --quiet 2>/dev/null; then
                GIT_CHANGES="${GIT_CHANGES}*"
            fi

            GIT_BRANCH="${GIT_BRANCH}${GIT_CHANGES}"
            return
        fi
        d=${d%/*}
    done
}
add-zsh-hook precmd git_branch
export PROMPT='%S%D %T%s %n@%M %B%d%b${GIT_BRANCH} %# '

zmodload zsh/complist
autoload -Uz compinit && compinit -C -d "$XDG_CACHE_HOME/zsh/.zcompdump"

zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' rehash true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%S%d (%n)%s'
zstyle ':completion:*' file-sort access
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

bindkey -v

# zprof
