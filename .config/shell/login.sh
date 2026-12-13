# shellcheck shell=sh

# load local files
# shellcheck disable=SC1091
if test -f "${HOME}/.config/shell/local.login.sh"; then . "${HOME}/.config/shell/local.login.sh"; fi
