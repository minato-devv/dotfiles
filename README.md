# dotfiles -- bare

Exploring absolute minimum configuration needed for pleasant zsh experience.

Setup:

```sh
zsh

git clone --depth 1 https://codeberg.org/minato-devv/dotfiles.git && cd dotfiles && git switch bare

ln -s "$PWD/.zshenv" "$HOME/" && source "$HOME/.zshenv"

#Properly creates needed directories
install -d -m 755 "$XDG_CONFIG_HOME/zsh" "$ZDOTDIR" "$XDG_STATE_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME"

#Create symlinks of all non-dot directories into config home
print -l *(/:a) | xargs -J % ln -sfn % "${XDG_CONFIG_HOME}/"

#Close the session and start another to ensure all startup files are sourced
```
