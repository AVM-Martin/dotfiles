#!/bin/sh -eu
#
# Bootstrap: setup zsh's dependencies.

sudo_if_nonroot() {
  if [ "$(id -u || true)" != "0" ]; then
    sudo "${@}"
  else
    "${@}"
  fi
}
