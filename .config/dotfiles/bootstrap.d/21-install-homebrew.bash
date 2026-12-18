#!/usr/bin/env bash
#
# Bootstrap: install homebrew.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -euo pipefail

source "${HOME}/.local/lib/posix-helper/sudo.sh"

if command -v "brew" > "/dev/null" 2>&1; then
  echo -e "brew is already installed, skipped"
  exit 0
fi

if test -n "${DOTFILES_MINIMAL:-}"; then
  echo -e "minimal bootstrap, skipped"
  exit 0
fi

if (ldd --version 2>&1 || true) | grep -i "musl" > "/dev/null"; then
  echo -e "musl detected instead of glibc, skipped"
  exit 0
fi

# invoke sudo command before run non-interactive installation
sudo_if_nonroot echo "hello"

# install homebrew
NONINTERACTIVE=1 bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh || true)"
