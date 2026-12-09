#!/bin/bash -eu
#
# Bootstrap: setup neovim's plugins.

if ! command -v "nvim" > "/dev/null" 2>&1; then
  echo -e "nvim is not installed, skipped"
  exit 0
fi

nvim --headless -i NONE -c "PlugInstall" -c "qa"
