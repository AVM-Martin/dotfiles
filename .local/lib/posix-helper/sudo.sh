#!/bin/sh
#
# POSIX-compatible helper: non-root sudo function.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -eu

sudo_if_nonroot() {
  if [ "$(id -u || true)" != "0" ]; then
    sudo "$@"
  else
    "$@"
  fi
}
