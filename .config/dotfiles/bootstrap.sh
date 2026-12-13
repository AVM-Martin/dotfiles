#!/bin/sh -eu
#
# Run bootstrap scripts inside `./bootstrap.d/`. Snatched with heavy modification.
#
# Refs: https://github.com/TheLocehiliosan/yadm/blob/0a5e7aa353621bd28a289a50c0f0d61462b18c76/contrib/bootstrap/bootstrap-in-dir

# shellcheck source-path=SCRIPTDIR/../../  # points to homedir

. "${HOME}/.config/shell/env.sh"

# run bootstrap

readonly BOOTSTRAP_D="${HOME}/.config/dotfiles/bootstrap.d"

# shellcheck disable=SC2312
find -L "${BOOTSTRAP_D}" -type f -name "[0-9][0-9]-*" | sort | while IFS= read -r bootstrap; do
  if test -x "${bootstrap}"; then
    printf "\033[1;96m%s\033[0m: execute\n" "$(basename "${bootstrap}")" >&2

    if ! "${bootstrap}"; then
      echo "Error: bootstrap '${bootstrap}' failed" >&2
      exit 1
    fi
  fi
done
