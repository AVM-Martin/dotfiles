#!/usr/bin/env bash
#
# Bootstrap: install starship.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -euo pipefail

source "${HOME}/.local/lib/posix-helper/defer.sh"

readonly STARSHIP_VERSION="1.24.0"

if command -v "starship" > "/dev/null" 2>&1; then
  if test -n "$(starship --version | grep "${STARSHIP_VERSION}" || true)"; then
    echo -e "starship (v${STARSHIP_VERSION}) is already installed, skipped"
    exit 0
  fi
fi

if test -n "${DOTFILES_MINIMAL:-}"; then
  echo -e "minimal bootstrap, skipped"
  exit 0
fi

tempfile=$(mktemp)
defer rm "${tempfile}"

curl -fsSLo "${tempfile}" https://starship.rs/install.sh
chmod u+x "${tempfile}"

# bypass zsh
unset ZSH_VERSION

# do installation
mkdir -p "${HOME}/bin"
"${tempfile}" --bin-dir "${HOME}/bin" --version "v${STARSHIP_VERSION}" --yes > "/dev/null" 2>&1
echo -e "starship v${STARSHIP_VERSION} installed"
