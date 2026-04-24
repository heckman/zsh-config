# ZSH for Humans

**tl;dr**: too hard to debug setup.

Current issue is *VS Code* integration,
and fed up trying to fix it.

I like the *p10k* prompt,
and will try to use it in a different framework.

## Configuration

The initial commit of this branch
which uses ZSH for Humans,
was built with the Z4H interactive setup,
with the following additions:

- config files (`.zshenv`,`zshrc`,`.p10k.zsh` )
  moved to `~/.config/zsh/`.
- new `~/.zshenv` created, which sets
  `ZDOTDIR` to `~/.config/zsh` and sources
  `$ZDOTDIR/.zshenv`.
- _iTerm2_ integration code added to `.zshrc`,
  and its integration files included in the repo.
- symlinks in `home-symlinks`
  to `~/.zshrc` and `~/.zshenv`
  for convenience.
- this `README.md`

## Issues

### _vscode_ integration not working.

Getting the `unknown option: --style` error
that was appearing in _iTerm2_
when it was trying to use integration featrues
without having sourced `.iterm2_shell_integration.zsh`.

Attempting to include the integration script
manually causes other errors as *Z4H* complains
that it executes zsh. (I think.)


