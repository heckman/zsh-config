# Path of Enclosing Script

While reading [the source of a zsh
plugin](https://raw.githubusercontent.com/zsh-users/zsh-syntax-highlighting/master/zsh-syntax-highlighting.zsh), I learnt that you can
get the directory of the enclosing script with:

```zsh
${${(%):-%N}:A:h}
```

Omitting the `:h` modifier will produce the absolute path to the script.

Unlike `$0`, `${(%):-%N}` will produce an enclosing script even if it
is sourced.
Like `$0`, `${(%):-%N}` will produce the name of the enclosing function,
if any, in which case `${${(%):-%N}:A:h}` will not be meaningful.

## Explanation

The quotes that follow are from the [The Z Shell Manual](https://zsh.sourceforge.io/Doc/Release/) on the pages about [expansion](https://zsh.sourceforge.io/Doc/Release/Expansion.html) and [prompt-expansion](https://zsh.sourceforge.io/Doc/Release/Prompt-Expansion.html).

### 1. Nested Substitution

> Substitution is performed from the inside outwards.

#### `${name:=word}` (Parameter Expansion)

> If name is unset or null then set it to word.

`:=` triggers the expansion, `${(%)%N)}` yields no result.

#### `%N` (Prompt Expansion)

> The name of the script, sourced file, or shell function that zsh is
> currently executing, whichever was started most recently. If there is none,
> this is equivalent to the p1arameter $0. An integer may follow the '%' to
> specify a number of trailing path components to show; zero means the full
> path. A negative integer specifies leading components.

#### `(%)` (Parameter Expansion Flag)

> Expand all % escapes in the resulting words in the same way as in prompts
> (see Prompt Expansion). If this flag is given twice, full prompt expansion
> is done on the resulting words, depending on the setting of the
> PROMPT_PERCENT, PROMPT_SUBST and PROMPT_BANG options.

#### `:A` (Modifier)

> Turn a file name into an absolute path as the 'a' modifier does, and then
> pass the result through the realpath(3) library function to resolve
> symbolic links.
>
> Note: on systems that do not have a realpath(3) library function,
> symbolic links are not resolved, so on those systems 'a' and 'A' are
> equivalent.
>
> Note: foo:A and realpath(foo) are different on some inputs.
> For realpath(foo) semantics, see the 'P' modifier.

#### `:a` (Modifier)

> Turn a file name into an absolute path: prepends the current directory, if
> necessary; remove '.' path segments; and remove '..' path segments and the
> segments that immediately precede them.
>
> This transformation is agnostic about what is in the filesystem, i.e. is on
> the logical, not the physical directory. It takes place in the same manner
> as when changing directories when neither of the options CHASE_DOTS or
> CHASE_LINKS is set. For example, '/before/here/../after' is always
> transformed to '/before/after', regardless of whether '/before/here' exists
> or what kind of object (dir, file, symlink, etc.) it is.

#### `:h[ digits ]` (Modifier) Remove a trailing pathname component, shortening

> The path by one directory level: this is the 'head' of the pathname. This
> works like 'dirname'. If the h is followed immediately (with no spaces or
> other separator) by any number of decimal digits, and the value of the
> resulting number is non-zero, that number of leading components is
> preserved instead of the final component being removed. In an absolute
> path the leading '/' is the first component, so, for example, if
> var=/my/path/to/something, then ${var:h3} substitutes /my/path.
> Consecutive '/'s are treated the same as a single '/'. In parameter
> substitution, digits may only be used if the expression is in braces, so
> for example the short form substitution $var:h2 is treated as ${var:h}2,
> not as ${var:h2}. No restriction applies to the use of digits in history
> substitution or globbing qualifiers. If more components are requested than
> are present, the entire path is substituted (so this does not trigger a
> 'failed modifier' error in history expansion).
