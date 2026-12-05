# dotfiles

Use symlinks:

```sh
git clone https://codeberg.org/minato-devv/dotfiles.git && cd dotfiles
mkdir -p "$HOME/.config"
ln -s "$PWD/.zshenv" "$HOME/" && source "$HOME/.zshenv"
find "$PWD" -type d -mindepth 1 -maxdepth 1 ! -name ".git" -exec ln -snf {} "${XDG_CONFIG_HOME:-$HOME/.config}/" \;
source "$XDG_CONFIG_HOME/zsh/.zshrc"
```
