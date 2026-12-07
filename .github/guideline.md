# Guideline

  * Consistent: maintain similar experience across different machines
  * Compatible: support both bash and zsh, and both macos and linux-based (debian, ubuntu, alpine)
  * Portable: easily moving my setup between systems
  * Customizable: support machine-specific customizations without changing core files


## Basic Rules

In order to keep this dotfiles agnostic, some rules are enforced:

  1. Use XDG base directory to declutter `$HOME`.
  1. Expand `XDG_*` variables manually to `${HOME}` or `~`. (Rationale: some apps can not expand env variables)
  1. Use absolute path (with `${HOME}` or `~` prefix) to include additional files. ~~Exception applies only for files within current directory~~ No exceptions.
  1. Declare dependencies explicitly (and write down the absolute path as a backref).
  1. Use relative symlink for anything inside `${HOME}` directory.
  1. Use `local.*` filename prefix pattern for local configuration.
  1. Create generic shell scripts (bash/zsh/etc), do not use specific dotfiles tools features.
  1. List down ignored files inside `*/.gitignore`. Other `.gitignore` file (with >= 2 level depths) means files will not be salvaged during machine reset.
  1. Maintain [bootstrap scripts](../.config/dotfiles/bootstrap.d/) idempotecy.


## Bootstrap Sequences

  * `0x`: setup OS-specific prerequisites
  * `1x`: -
  * `2x`: install packages
  * `3x`: -
  * `4x`: adjust OS-level settings
  * `5x`: setup tools and apps
  * `6x`: -
  * `7x`: -
  * `8x`: -
  * `9x`: custom scripts


## Cleanup Procedures

These steps do not revert machine state, but to clear dotfiles presence and this might breaks things.

```bash
rm .config/.gitignore .local/.gitignore # and backup important files
git checkout zero
rm -rf .cache .config .local .ssh .editorconfig
```
