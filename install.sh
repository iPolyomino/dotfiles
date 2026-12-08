#!/bin/sh

sudo apt update
sudo apt upgrade

sudo apt install zsh zsh-doc curl git tmux\
    vim emacs jq rsync

# neovim
curl -LO https://github.com/neovim/neovim/releases/download/stable/nvim.appimage
chmod u+x nvim.appimage
sudo mv nvim.appimage /usr/local/bin/nvim
