#Remove rwx permissions from others and other groups
umask 077

#Disable ~/.zsh_sessions/ for Apple Terminal
export SHELL_SESSIONS_DISABLE=1

#Location of rest of zsh startup files
export ZDOTDIR="${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}"
