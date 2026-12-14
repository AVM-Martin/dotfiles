# shellcheck shell=bash # zsh is unsupported
# shellcheck source-path=SCRIPTDIR/../../  # points to homedir

# load unified config
source "${HOME}/.config/shell/login.sh"

# shellcheck disable=SC1091 # ignore inexist file error
if test -f "${HOME}/.config/zsh/local.zlogin"; then source "${HOME}/.config/zsh/local.zlogin"; fi
