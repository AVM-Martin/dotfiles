# shellcheck shell=bash # zsh is unsupported
# shellcheck source-path=SCRIPTDIR/../../  # points to homedir

alias ls="ls --color=auto"
alias ll="ls --color=auto -l"
alias la="ls --color=auto -lA"

alias grep="grep --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn,.idea,.tox}"
alias fgrep="grep -F --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn,.idea,.tox}"
alias egrep="grep -E --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn,.idea,.tox}"

alias diffs="diff --color=always --ignore-trailing-space --strip-trailing-cr"
