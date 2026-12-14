# shellcheck shell=sh
# shellcheck source-path=SCRIPTDIR/../../  # points to homedir

export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_STATE_HOME="${HOME}/.local/state"

# homebrew if installed
export PATH="/opt/homebrew/bin:/home/linuxbrew/.linuxbrew/bin:${HOME}/.linuxbrew/bin${PATH:+:${PATH}}"
if command -v "brew" > "/dev/null" 2>&1; then
  eval "$(brew shellenv || true)"
fi

# shellcheck disable=SC2155 # ignore return value
export GPG_TTY="$(tty)"

# export variables for cleaner homedir
. "${HOME}/.config/shell/env-xdgvars.sh"

# load local files
# shellcheck disable=SC1091 # ignore inexist file error
if test -f "${HOME}/.config/shell/local.env.sh"; then . "${HOME}/.config/shell/local.env.sh"; fi
