#!/bin/sh
#
# POSIX-compatible helper: defer function.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -eu

_DEFER_CMDS=""

_run_defers() {
  eval "${_DEFER_CMDS}"
}

defer() {
  _escaped=""
  for _arg in "$@"; do
    _quoted=$(printf "%s" "${_arg}" | sed "s/'/'\\\\''/g")
    _escaped="${_escaped:+"${_escaped} "}'${_quoted}'"
  done

  _DEFER_CMDS="${_escaped};${_DEFER_CMDS:+" ${_DEFER_CMDS}"}"
  trap '_run_defers' EXIT
}
