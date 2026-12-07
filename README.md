# dotfiles

Use symlinks to setup:

```sh
git clone --depth 1 https://codeberg.org/minato-devv/dotfiles.git && cd dotfiles

ln -s "$PWD/.zshenv" "$HOME/" && source "$HOME/.zshenv"

install -d -m 755 "$XDG_CONFIG_HOME" "$ZDOTDIR" "$XDG_STATE_HOME/zsh" "$XDG_CACHE_HOME/zsh" "$XDG_DATA_HOME"

find "$PWD" -type d -mindepth 1 -maxdepth 1 ! -name ".git" -exec ln -snf {} "${XDG_CONFIG_HOME}/" \;

source "$XDG_CONFIG_HOME/zsh/.zshrc"
```
