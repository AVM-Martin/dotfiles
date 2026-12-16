#!/bin/sh
#
# Bootstrap: install base package using apk (alpine linux).

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -eu

if ! command -v "apk" > "/dev/null" 2>&1; then
  echo "not managed by apk, skipped"
  exit 0
fi

. "${HOME}/.local/lib/posix-helper/sudo.sh"

sudo_if_nonroot apk fix
sudo_if_nonroot apk add git
sudo_if_nonroot apk add curl bash
sudo_if_nonroot apk add ruby gcompat
