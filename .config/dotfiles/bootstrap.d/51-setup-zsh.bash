#!/usr/bin/env bash
#
# Bootstrap: setup zsh's dependencies.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -euo pipefail

# directory for zsh history and zcompdump
# creating directories hurt no one
mkdir -p "${HOME}/.cache/zsh"
mkdir -p "${HOME}/.local/state/zsh"
