# dotfiles

Personal configs and libraries, managed under dotfiles.


## Setup

I'll try to comply with popular tools listed in [dotfiles page](https://dotfiles.github.io/utilities/), you can check the details in [this page](install.md).

Naturally, you need to pre-install `git`, but some tools require additional setup.

### yadm

Repo: https://github.com/TheLocehiliosan/yadm
(`3.5.0`)

```bash
# required  : git
# additional: curl bash
cd $HOME
tempfile=$(mktemp) && curl -fLo $tempfile https://github.com/TheLocehiliosan/yadm/raw/3.5.0/yadm && chmod u+x $tempfile
$tempfile clone --no-bootstrap https://github.com/AVM-Martin/dotfiles
$tempfile submodule update --init --checkout .local/lib/yadm

# export DOTFILES_MINIMAL=1
$tempfile bootstrap

rm $tempfile && unset tempfile
```
