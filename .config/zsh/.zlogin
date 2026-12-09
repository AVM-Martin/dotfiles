# shellcheck shell=bash # zsh is unsupported

# load unified config
source "${HOME}/.config/shell/login.sh"

if test -f "${HOME}/.config/zsh/local.zlogin"; then source "${HOME}/.config/zsh/local.zlogin"; fi
