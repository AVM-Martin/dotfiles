# shellcheck shell=bash # zsh is unsupported

# load unified config
source "${HOME}/.config/shell/logout.sh"

if test -f "${HOME}/.config/zsh/local.zlogout"; then source "${HOME}/.config/zsh/local.zlogout"; fi
