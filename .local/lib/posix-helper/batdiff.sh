#!/bin/sh
#
# POSIX-compatible helper: display rich-text diff (inside bat).

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -eu

batdiff() {
  if ! command -v "bat" > "/dev/null" 2>&1; then
    echo "command 'bat' is not found, skipped" >&2
    return 127
  fi

  (diff --color=always "$2" "$3" || true) \
    | (grep -e "\(>\|<\) " || true) \
    | bat --language diff --paging never --file-name "$1"
}
