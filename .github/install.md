# Installation

  * :white_check_mark: Manual (ofc)
  * :x: [Chezmoi](#chezmoi)
  * :white_check_mark: [Dotbot](#dotbot)
  * :white_check_mark: [Git-Bare](#git-bare)
  * :grey_question: [GNU Stow](#gnu-stow)
  * :grey_question: [Home Manager](#home-manager)
  * :warning: [Mackup](#mackup)
  * :white_check_mark: [Yadm](readme.md#yadm)


## Git Bare

:white_check_mark: Supported

Although this is feasible, it is better to use [yadm](readme.md#yadm).

```bash
# required  : git
# additional: -
DOTFILES_DIR="$HOME/.local/share/dotfiles/bare.git"

alias dotfiles="git --git-dir='$DOTFILES_DIR' --work-tree='$HOME'"
echo 'alias dotfiles="git --git-dir='$DOTFILES_DIR' --work-tree='$HOME'"' >> "$HOME/.bashrc"

cd $HOME
git clone --bare https://github.com/AVM-Martin/dotfiles $DOTFILES_DIR
dotfiles checkout
dotfiles submodule update --init

# export DOTFILES_MINIMAL=1
$HOME/.config/dotfiles/bootstrap.sh

unset DOTFILES_DIR
```


## GNU Stow

TBA


## Dotbot

:white_check_mark: Supported

Repo: https://github.com/anishathalye/dotbot
(`v1.20.1`)

```bash
# required  : git
# additional: python3
DOTFILES_DIR="$HOME/.local/share/dotfiles"

git clone https://github.com/AVM-Martin/dotfiles $DOTFILES_DIR
git -C $DOTFILES_DIR submodule update --init --checkout .local/lib/dotbot
cd $DOTFILES_DIR

# export DOTFILES_MINIMAL=1
$DOTFILES_DIR/.config/dotbot/install

unset DOTFILES_DIR
```


## Chezmoi

:x: Not Supported

Repo: https://github.com/twpayne/chezmoi
(`v2.60.1`)

> What are chezmoi's key features?
>   * Flexible
>   * Personal and secure
>   * Transparent
>   * Declarative and robust
>   * Fast and easy to use
>
> *https://www.chezmoi.io/what-does-chezmoi-do/*

Even though chezmoi has a lot of amazing features, it uses template engine
to achieve flexibility and personalized config cross instances.
Therefore the originality and file structures are not preserved,
hence vendor agnosticism is harder to achieve.


## Mackup

:warning: Partially Supported

Repo: https://github.com/lra/mackup
(`0.10.1`)

TBA


## Home Manager

Repo: https://github.com/nix-community/home-manager

TBA
