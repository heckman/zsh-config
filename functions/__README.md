# functions

The functions were formerly in the zsh config, so they
are included here rather than in a function library
elsewere.

When using MacOS, they will all be autoloaded by
`.zshrc`. As will the function in the subdirectories,
which are extracted from zsh plugins.

Both this directory and its subdirectories are added
to the fpath, in that order.

They are intended for use from the command line, so
they resemble scripts, with error messages and such.
The also have script-like names: kebab-case rather
than snake_case, which is what I typically use for
function names.

If used frequenly, they shall be aliased.
