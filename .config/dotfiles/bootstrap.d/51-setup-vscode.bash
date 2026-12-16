#!/usr/bin/env bash
#
# Bootstrap: setup vscode's settings.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

set -euo pipefail

source "${HOME}/.local/lib/posix-helper/defer.sh"

if ! command -v "code" > "/dev/null" 2>&1; then
  echo -e "vscode is not installed, skipped"
  exit 0
fi

# symlink settings on macos
if [[ "$(uname -s || true)" == "Darwin" ]]; then
  readonly CONFIG_LINUX_HOME="${HOME}/.config/Code/User"
  readonly CONFIG_MACOS_HOME="${HOME}/Library/Application Support/Code"

  mkdir -p "${CONFIG_MACOS_HOME}/User/"

  (find "${CONFIG_LINUX_HOME}" -mindepth 1 -maxdepth 1 || true) | while IFS= read -r linked; do
    ln -sf "${linked}" "${CONFIG_MACOS_HOME}/User/"
  done
fi

# install vscode extensions (exclude empty lines and '#'-prefixed comments)
while IFS= read -r ext; do
  tempfile=$(mktemp)
  defer rm "${tempfile}"

  code --install-extension "${ext}" > "${tempfile}"
  grep --color=never "Extension '${ext%\@*}' v[^ ]\+ was successfully installed." "${tempfile}" || true
done < <(grep -v '^#\|^$' "${HOME}/.config/Code/extensions.list" || true)
