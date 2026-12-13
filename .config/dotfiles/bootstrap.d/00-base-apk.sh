#!/bin/sh -eu
#
# Bootstrap: install base package using apk (alpine linux).

if ! command -v "apk" > "/dev/null" 2>&1; then
  echo "not managed by apk, skipped"
  exit 0
fi

# shellcheck disable=SC1091
. "${HOME}/.config/dotfiles/bootstrap.d/helper.sh"

sudo_if_nonroot apk fix
sudo_if_nonroot apk add git
sudo_if_nonroot apk add curl bash
sudo_if_nonroot apk add ruby gcompat
