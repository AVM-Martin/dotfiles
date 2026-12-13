#!/bin/bash -eu
#
# Bootstrap: install homebrew.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

if command -v "brew" > "/dev/null" 2>&1; then
  echo -e "brew is already installed, skipped"
  exit 0
fi

if test -n "${DOTFILES_MINIMAL:-}"; then
  echo -e "minimal bootstrap, skipped"
  exit 0
fi

. "${HOME}/.config/dotfiles/bootstrap.d/helper.sh"

# invoke sudo command before run non-interactive installation
sudo_if_nonroot echo "hello"

# install homebrew
NONINTERACTIVE=1 bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh || true)"
