# Zsh configuration using ZSH for Humans

## Startup files

- Both `~/.zshrc` and `~/.zshenv` are symplinks to
  `$ZDOTDIR/home/.zshenv` and `$ZDOTDIR/home/.zshrc`.
- `$ZDOTDIR/home/.zshenv` does nothing but set
  `ZDOTDIR` to `~/.config/zsh` and source
  `$ZDOTDIR/.zshenv`.
- `$ZDOTDIR/home/.zshrc` starts off as comments
  follwed by a return statement, which is superfluous
  because it is never sourced. It serves as a place
  for overstepping programs (that don't understand
  `ZDOTDIR`) to append their crap. (Looking at you
  _Bun_!).
- The sourced config files (`.zshenv`, `zshrc`,
  `.p10k.zsh`) are located in `$ZDOTDIR`.
- `$ZDOTDIR/zshrc` also ends with a return statement,
  preveinting automated additions.

## Subdirectories

Subdirectories and files are relative to `$ZDOTDIR`
unless otherwise noted.

- `home` contains files for the home directory, which
  are symlinked from `$HOME`.
- `rc.d` contains files sourced by `.zshrc`.
  - Only files starting with a number with a `zsh`
    extension are sourced, in numerical order.
  - Files with more than one extension are included
    conditionally: the first extension must include
    the ostype or host name of the system. (OS types
    are shortened to darwin, bsd, and linux.)
  - A few unsourced files are included for reference,
    or possible future use.
- `functions` contain autoloaded functions on the
  `fpath`. All files within not starting with a `_`
  are autoloaded. The same go for subdirectories, next
  on the `fpath`. They are for functions extracted
  from plugins and other sources.
- `functions.darwin` is just like functions, but only
  sourced by MacOS systems. It contains the
  subdirectory `ohmyzsh` which contains functions
  extracted from ohmyzsh plugins. Other directories
  can be added. they will be included if their
  extensions include the OS type or host name. They
  can match more than of these at once, for example
  `functions.darwin-bsd` will be used by both MacOS
  and any flavour of BSD. Note that they are separated
  by anyhing other than a `.`, or nothing at all.
- `private` contains files that are not included in
  the repository. Although the directory will not
  appear in the repositroy, the repository includes
  symbolic links to the files within it.
- `_*` are symbolic links to helpful references. They
  are not used by the configuration itself and can be
  omitted.
- `scripts` contains helpful tools for building and
  debugging the configuration. Its contents are described
  in [its own README](./scripts/README.md).
