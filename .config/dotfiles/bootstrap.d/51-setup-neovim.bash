#!/usr/bin/env bash
#
# Bootstrap: setup neovim's plugins.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -euo pipefail

if ! command -v "nvim" > "/dev/null" 2>&1; then
  echo -e "nvim is not installed, skipped"
  exit 0
fi

nvim --headless -i NONE -c "PlugInstall" -c "qa"
