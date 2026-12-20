# dotfiles

Use symlinks to setup:

```sh
zsh

git clone --depth 1 https://codeberg.org/minato-devv/dotfiles.git && cd dotfiles && git switch main

#Grab required environment variables
source .zshenv

#Properly creates needed directories
install -d -m 700 "$XDG_CONFIG_HOME" "${XDG_STATE_HOME}/{vim,zsh}" "${XDG_CACHE_HOME}/zsh" "$XDG_DATA_HOME"

#Create symlinks of all non-dot directories into config home
ln -sfn .zshenv(.D:a) "${HOME}/"
print -l *(/:a) | xargs -J % ln -sfn % "${XDG_CONFIG_HOME}/"

#Close the session to ensure a clean slate
```
