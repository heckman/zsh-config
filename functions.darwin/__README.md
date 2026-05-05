# functions.darwin

This directory contains functions specific to *MacOS*.

The functions were formerly in the *zsh* config,
so they are included here rather than in a function library elsewere.

When using *MacOS*, all functions that do not begin with `_`
will be autoloaded from `.zshrc`,
as will the function in the subdirectories,
which are extracted from *zsh* plugins.

Note that some plugins use functions that begin with `_`
as helper functions, these will need to be loaded
by the functions that require them.

Both this directory and its subdirectories
are added to the `fpath`, in that order.

They are intended for use from the command line,
so they resemble scripts, with error messages and such.
The also have script-like names:
`kebab-case` rather than `snake_case`,
which is what I typically use for function names.

If used frequently, they shall be aliased.
