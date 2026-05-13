---
automatically generated: 2026-05-08T00:21:05-0400
script files:
  - $ZDOTDIR/scripts/copy-completion
  - $ZDOTDIR/scripts/extract-functions
  - $ZDOTDIR/scripts/list-duplicate-aliases
  - $ZDOTDIR/scripts/list-duplicate-dir-hashes
  - $ZDOTDIR/scripts/update-extractions
  - $ZDOTDIR/scripts/update-scripts-readme
---
# ZDOTDIR Scripts

These scripts are for building and debugging Zsh startug scripts.

## In `$ZDOTDIR/scripts/`

### copy-completion

```
Usage: copy-completion [OPTIONS] [--] SOURCEFILE DESTDIR

Copy SOURCEFILE to DESTDIR, up until the first occcurrence of `compinit`.

Hopefully this will leave the completion functions intact,
and only remove the commands that enable the completions.

Options:

-f, --force     clobber existing files in DESTDIR
-h, --help	print this help and exit

Options cannot be chained.

```

### extract-functions

```
Usage: extract-functions [OPTIONS] SOURCEFILE DESTDIR [FUNCTIONS...]
       extract-functions --help|-h

Sources SOURCEFILE. Writes functions and completions to DESTDIR,
and write alias and environment definitions to stdout, or to a file
if specified witht he --output (or -o) option.

If FUNCTIONS are specified, only those functions will be extracted,
as well as any of the same name with an underscore prepended.

Options:

-f, --force:            clobber existing files in DESTDIR
-p, --path              track path modifications
-x, --except            inlcude all function except those specified
-o, --output  DESTFILE  write output to DESTFILE rather than stdout
                        this will replace an existing file eith (-f/--force)
			and fail if there is an existing file otherwise
-a, --append  DESTFILE  append to DESTFILE rather than replacing it,
                        creating it if it does not exist.

Unless the --path (or -p) option, modifications to the path will not be
included in the output.

When the --path (or -p) option is used, the path will be set to '$PATH'
before the file is sourced, so commands within will require absolute paths.

If the only argument is --help (or -h), print this help and exit.

```

### list-duplicate-aliases

```
Usage: list-duplicate-aliases [OPTIONS] [LIST]

Print aliases defined in .zshrc and the files it sources.
This is done by tracing the execution of the scripts, and
parsing for alias definitions.

LIST:
  dup   Only print aliases that are defined more than once. (Default)
  all   Print all definitions of all aliases, highlighting duplicates.
  def   Only print the final definition of each alias,
        without reporting duplicate definitions.

OPTIONS:
  -p, --prefix <VAL>  remove VAL from path to filename (default="")
  -P, --pad <VAL>     insert VAL before path to filename
  -c, --color         print in colour (default)
  -C, --no-color      no colour
  -s, --space         add an empty line between conflicting sets (default)
  -S, --no-space      no empty lines
  -t, --tail          remove all directories from path to filename
  -T, --no-tail       print full paths (default)
  -f, --file          print the filename (default)
  -F, --no-file       dont print the filename

      --aliases       print as alias commands, also sets -C and -F
                      (which can be reset with -f and -c), and
		      makes the default list `def` rather than `dup`.

      --table         print as a tab-separated table, also sets -C -T -f
                      (which can be changed with -c -t and -F),
                      and makes the default list `all`

  -h, --help          print this help

Using the upper-case and lower-case options of the same letter will
result in unexpected behaviour, as the options are not parsed in a
consistent order--except for --aliases and --table which are first.

Exit status:
  0        no duplicates (or LIST is `def`)
  1        unspecified error
  2        usage error
  101-201  1 to 101+ duplicates found

```

### list-duplicate-dir-hashes

```
Usage: list-duplicate-dir-hashes [-h|--help]

This script checks for multiple directory hashes
hashed to the same name in certain files.

It parses `rc.d/*-dirs{,.*$ostype*,.*$hostname*}.zsh`.
Each dir hash must be on its own line in the format
/^	<hash>	<variable-name>	<dir>$/.

The <variable-name> is ignored. If the hash was set by the
variable, then the value reported for <dir> may be incorrect.

Only duplicate hashes are reported.

The `-h or `--help` options do what you would expect.

```

### update-extractions

```
Usage: update-extractions [-h|--help]

Calls `extract-functions` to extract specified functions.

Currently, it extracts all functions from the ohmyzsh/macos plugin,
ascwell as its one dependency from ohmyzsh/lib/functions.zsh.
Environment variables and aliases are extracted to the same file in `rc.d`.

The `-h or `--help` options do what you would expect.

```

### update-scripts-readme

```
Usage: update-scripts-readme

Updates the `$ZDOTDIR/scripts/README.md` file.

Options:
	-h, --help  Show this very short help message

```
