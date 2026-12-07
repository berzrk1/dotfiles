# dotfiles

## Installation

```sh
# arch
sudo pacman -Syu chezmoi git-delta fzf ripgrep tmux fd eza bat starship fish fisher kitty neovim ttf-fantasque-nerd npm

# kali
sudo apt install chezmoi git-delta fzf ripgrep tmux fd-find eza bat starship fish kitty neovim fonts-fantasque-sans npm
```

## Post-Installation

```sh
# Install fish plugins
fisher update

# Install tmux plugins
# prefix + shift + I
```

## Optional

- `aha` (kitty: saves the scrollback as a colored HTML page with `ctrl+space` then `shift+p`)

```sh
# arch
sudo pacman -S aha

# kali
sudo apt install aha

# macOS
brew install aha
```
