# shellcheck shell=bash # zsh is unsupported
# shellcheck source-path=SCRIPTDIR/../../../  # points to homedir
# shellcheck disable=SC2034 # used by other scripts
# shellcheck disable=SC2154 # global variable

# https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/rkj-repos.zsh-theme
# https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/ys.zsh-theme

# user, host, full path, and time/date on two lines for easier vgrepping

ZSH_THEME_GIT_PROMPT_DIRTY="+"
ZSH_THEME_GIT_PROMPT_CLEAN=""


function mybasecolor() {
  echo "%B%{${fg[blue]}%}"
}

function myuserhost() {
  echo "%B%{${fg[green]}%}%n@%m%b$(mybasecolor || true)"
}

function myvenv(){
  # https://github.com/ohmyzsh/ohmyzsh/blob/master/plugins/virtualenv/virtualenv.plugin.zsh
  [[ -n ${VIRTUAL_ENV} ]] || return
  echo " %B%{${fg[yellow]}%}(${VIRTUAL_ENV:t:gs/%/%%})%b$(mybasecolor || true)"
}
export VIRTUAL_ENV_DISABLE_PROMPT=1

function mypath() {
  # use dots to shorten path
  # https://unix.stackexchange.com/a/273567
  echo " %B%{${fg[red]}%}%(5~|%-1~/.../%3~|%4~)%b$(mybasecolor || true)"
}

function mygit() {
  if ! git rev-parse --short HEAD > /dev/null 2>&1; then
    return
  fi

  local ref
  ref="$(command git symbolic-ref HEAD 2> /dev/null)" \
    || ref="tag:$(command git describe --tags --exact-match HEAD 2> /dev/null)" \
    || ref="-"

  local short_sha
  short_sha=$(command git rev-parse --short HEAD 2> /dev/null) \
    || short_sha="-"

  local git_dirty
  git_dirty="%{${fg[red]}%}$(parse_git_dirty)%{${fg[yellow]}%}"
  echo " %B%{${fg[yellow]}%}(${short_sha} ${ref#refs/heads/}${git_dirty})%b$(mybasecolor || true)"
}

function mytime() {
  echo "%B%{${fg[yellow]}%}%D{%H:%M:%S}$(mybasecolor || true)%b"
}

function myretcode() {
  echo "%B%{${fg[green]}%}%?%b$(mybasecolor || true)"
}


PROMPT=$'$(mybasecolor)┌─[$(myuserhost)]$(myvenv)$(mypath)$(mygit)
└─[$(mytime) $(myretcode)]%b%{$reset_color%} $ '

PS2=$' \e[0;34m%}%B>%{\e[0m%}%b '
