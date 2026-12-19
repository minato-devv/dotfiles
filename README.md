# dotfiles -- bare

Exploring absolute minimum configuration needed for pleasant zsh experience.

Setup:

```sh
zsh

git clone --depth 1 https://codeberg.org/minato-devv/dotfiles.git && cd dotfiles && git switch bare

#Grab required environment variables
source .zshenv

#Properly creates needed directories
install -d -m 700 "$XDG_CONFIG_HOME" "$XDG_STATE_HOME/vim" "$XDG_CACHE_HOME" "$XDG_DATA_HOME"

#Create symlinks of all non-dot directories into config home
ln -sfn .zshenv(.D:a) "${HOME}/"
print -l *(/:a) | xargs -J % ln -sfn % "${XDG_CONFIG_HOME}/"

#Close the session to ensure a clean slate
```
