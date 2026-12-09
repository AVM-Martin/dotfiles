# shellcheck shell=bash # zsh is unsupported

# load unified config
source "${HOME}/.config/shell/profile.sh"

if test -f "${HOME}/.config/zsh/local.zprofile"; then source "${HOME}/.config/zsh/local.zprofile"; fi
