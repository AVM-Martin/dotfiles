#!/bin/sh
#
# Bootstrap: install base package from apt (debian/ubuntu).

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -eu

if ! command -v "apt" > "/dev/null" 2>&1; then
  echo "not managed by apt, skipped"
  exit 0
fi

. "${HOME}/.local/lib/posix-helper/sudo.sh"

sudo_if_nonroot apt update
sudo_if_nonroot apt install --no-upgrade --yes git
sudo_if_nonroot apt install --no-upgrade --yes curl bash
sudo_if_nonroot apt install --no-upgrade --yes ruby
