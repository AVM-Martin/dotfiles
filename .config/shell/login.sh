# shellcheck shell=sh
# shellcheck source-path=SCRIPTDIR/../../  # points to homedir

# load local files
# shellcheck disable=SC1091 # ignore inexist file error
if test -f "${HOME}/.config/shell/local.login.sh"; then . "${HOME}/.config/shell/local.login.sh"; fi
