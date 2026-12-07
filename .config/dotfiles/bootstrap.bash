#!/bin/bash -eu
#
# Run bootstrap scripts inside `./bootstrap.d/`. Snatched with modification.
#
# Refs: https://github.com/TheLocehiliosan/yadm/blob/0a5e7aa353621bd28a289a50c0f0d61462b18c76/contrib/bootstrap/bootstrap-in-dir

# shellcheck disable=SC1091
source "${HOME}/.config/shell/env.bash"

# helper

function sudo_if_nonroot() {
  if [[ "${EUID:-${UID}}" != "0" ]]; then
    sudo "${@}"
  else
    "${@}"
  fi
}

export -f sudo_if_nonroot

# run bootstrap

# shellcheck disable=SC2312
find -L "${HOME}/.config/dotfiles/bootstrap.d" -type f | sort | while IFS= read -r bootstrap; do
  if test -x "${bootstrap}" && [[ ! "${bootstrap}" =~ "##" && ! "${bootstrap}" =~ "~$" ]]; then
    echo -e "\033[1;96m$(basename "${bootstrap}")\033[0m: execute" >&2

    if ! "${bootstrap}"; then
      echo "Error: bootstrap '${bootstrap}' failed" >&2
      exit 1
    fi
  fi
done
