#!/bin/sh -eu
#
# Bootstrap: setup zsh's dependencies.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

sudo_if_nonroot() {
  if [ "$(id -u || true)" != "0" ]; then
    sudo "${@}"
  else
    "${@}"
  fi
}
