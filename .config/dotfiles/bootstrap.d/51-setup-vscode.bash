#!/bin/bash -eu
#
# Bootstrap: setup vscode's settings.

# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir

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
(grep -v '^#\|^$' "${HOME}/.config/Code/extensions.list" || true) | while IFS= read -r ext; do
  tempfile=$(mktemp)
  code --install-extension "${ext}" > "${tempfile}"
  grep --color=never "Extension '${ext%\@*}' v[^ ]\+ was successfully installed." "${tempfile}" || true
  rm "${tempfile}"
done
