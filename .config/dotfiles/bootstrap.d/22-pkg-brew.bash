#!/usr/bin/env bash
#
# Bootstrap: install basic package using homebrew.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -euo pipefail

if ! command -v "brew" > "/dev/null" 2>&1; then
  echo -e "brew is not installed, skipped"
  exit 0
fi

# install complete list
brew bundle install --quiet --no-upgrade --file="${HOME}/.config/dotfiles/bootstrap.d/Brewfile"
