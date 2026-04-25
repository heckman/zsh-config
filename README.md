# ZSH for Humans

**tl;dr**: too hard to debug setup.

Current issue is _VS Code_ integration,
and fed up trying to fix it.

I like the _p10k_ prompt,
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

### _iTerm2_ integration (closed)

Getting the `unknown option: --style` error when
trying to use file completion in _iTerm2_.

Fixable by either turning off integration in the
_iTerm2_ profile, or by including the integration
script in `.zshrc`, which is what I did.

Later I deleted it and, surprisingly,
the problem did not come back.
In case it does, I'm going to leave this here:

```zsh
## iTerm
if [[ "$TERM_PROGRAM" == "iTerm.app" && -e "${ZDOTDIR}/.iterm2_shell_integration.zsh" ]]
then
	source "$ZDOTDIR/.iterm2_shell_integration.zsh"
fi
```

### _vscode_ integration (closed)

Getting the `unknown option: --style` error when
using _vscode_'s integrated terminal.

Attempting to include the integration script
manually causes other errors as _Z4H_ complains
that it executes zsh. (I think.)

Fixed by turning off integrations.
The chat and suggestions shortcuts still work
(`⌘I` and `^S`).
Hopefully nothing important is lost.

## Going forward

For future reference, these are the shell options
that differ from their default values, after `z4h init`,

and before any additional settings.

My marks indicate the following:

| Mark | Meaning                                   |
| :--: | ----------------------------------------- |
|  ✅  | works for me                              |
|  ❌  | going to change this one                  |
|  ✴️  | check this out in practice (completions)  |
|  OK  | these are fine, probably required for Z4H |
|  —   | immutable                                 |

| Option                                                                                                    |     | Notes                                     | Section                                                                                                                                                                                                                                                                                                                                           |
| --------------------------------------------------------------------------------------------------------- | :-: | ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`ALWAYS_TO_END`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-ALWAYSTOEND)                  | ✴️  |                                           | [16.2.2 Completion](https://zsh.sourceforge.io/Doc/Release/Options.html#Completion-4)                                                                                                                                                                                                                                                             |
| [`AUTO_CD`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-AUTOCD)                             | ✅  |                                           | [16.2.1 Changing Directories](https://zsh.sourceforge.io/Doc/Release/Options.html#Changing-Directories)                                                                                                                                                                                                                                           |
| [`AUTO_PUSHD`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-AUTOPUSHD)                       | ✅  |                                           | [16.2.1 Changing Directories](https://zsh.sourceforge.io/Doc/Release/Options.html#Changing-Directories),<br />[15.6 Parameters Used By The Shell](https://zsh.sourceforge.io/Doc/Release/Parameters.html#Parameters-Used-By-The-Shell)                                                                                                            |
| [`NO_AUTO_REMOVE_SLASH`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-AUTOREMOVESLASH)       | ✴️  |                                           | [16.2.2 Completion](https://zsh.sourceforge.io/Doc/Release/Options.html#Completion-4)                                                                                                                                                                                                                                                             |
| [`NO_BEEP`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-BEEP)                               | ❌  | I want (silent) beeps                     | [16.2.12 Zle](https://zsh.sourceforge.io/Doc/Release/Options.html#Zle)                                                                                                                                                                                                                                                                            |
| [`NO_BG_NICE`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-BGNICE)                          | OK  | probably needed for z4h                   | [16.2.7 Job Control](https://zsh.sourceforge.io/Doc/Release/Options.html#Job-Control)                                                                                                                                                                                                                                                             |
| [`C_BASES`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-CBASES)                             | ✅  |                                           | [16.2.9 Scripts and Functions](https://zsh.sourceforge.io/Doc/Release/Options.html#Scripts-and-Functions)                                                                                                                                                                                                                                         |
| [`EXTENDED_GLOB`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-EXTENDEDGLOB)                 | ✅  |                                           | [16.2.3 Expansion and Globbing](https://zsh.sourceforge.io/Doc/Release/Options.html#Expansion-and-Globbing),<br />[14.3.1 Parameter Expansion Flags](https://zsh.sourceforge.io/Doc/Release/Expansion.html#Parameter-Expansion-Flags),<br />[14.8 Filename Generation](https://zsh.sourceforge.io/Doc/Release/Expansion.html#Filename-Generation) |
| [`EXTENDED_HISTORY`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-EXTENDEDHISTORY)           | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`NO_FLOW_CONTROL`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-FLOWCONTROL)                | ✅  |                                           | [16.2.6 Input/Output](https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput)                                                                                                                                                                                                                                                       |
| [`NO_GLOBAL_RCS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-GLOBALRCS)                    | OK  | disables zsh config in /etc               | [16.2.5 Initialisation](https://zsh.sourceforge.io/Doc/Release/Options.html#Initialisation)                                                                                                                                                                                                                                                       |
| [`HIST_EXPIRE_DUPS_FIRST`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTEXPIREDUPSFIRST) | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`HIST_FCNTL_LOCK`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTFCNTLLOCK)              | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`HIST_FINDNODUPS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTFINDNODUPS)             | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`HIST_IGNOREDUPS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTIGNOREDUPS)             | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`HIST_IGNORESPACE`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTIGNORESPACE)           | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`HIST_SAVENODUPS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTSAVENODUPS)             | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`HIST_VERIFY`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTVERIFY)                     | ✅  | don't execute history selections directly | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`INTERACTIVE`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-INTERACTIVE)                    | ✅  | _(immutable)_                             | [16.2.11 Shell State](https://zsh.sourceforge.io/Doc/Release/Options.html#Shell-State)                                                                                                                                                                                                                                                            |
| [`INTERACTIVE_COMMENTS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-INTERACTIVECOMMENTS)   | ✅  |                                           | [16.2.6 Input/Output](https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput)<br />[6.7 Comments](https://zsh.sourceforge.io/Doc/Release/Shell-Grammar.html#Comments)                                                                                                                                                               |
| [`NO_LIST_TYPES`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-LISTTYPES)                    | ✴️  | trailing mark in file completions         | [16.2.2 Completion](https://zsh.sourceforge.io/Doc/Release/Options.html#Completion-4)                                                                                                                                                                                                                                                             |
| [`LOGIN`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-LOGIN)                                |  —  | _(immutable)_                             | [16.2.11 Shell State](https://zsh.sourceforge.io/Doc/Release/Options.html#Shell-State)<br />[5.1 Startup/Shutdown Files](https://zsh.sourceforge.io/Doc/Release/Files.html#Startup_002fShutdown-Files)                                                                                                                                            |
| [`PROMPT_SUBST`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-PROMPTSUBST)                   | OK  | p10x probably depends on this             | [16.2.8 Prompting](https://zsh.sourceforge.io/Doc/Release/Options.html#Prompting)                                                                                                                                                                                                                                                                 |
| [`SHARE_HISTORY`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-SHAREHISTORY)                 | ✅  |                                           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                                                                                                                                     |
| [`SHIN_STDIN`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-SHINSTDIN)                       |  —  | _(immutable)_                             | [16.2.11 Shell State](https://zsh.sourceforge.io/Doc/Release/Options.html#Shell-State)                                                                                                                                                                                                                                                            |
| [`TYPESET_SILENT`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-TYPESETSILENT)               | OK  | typeset -m VAR to print value             | [16.2.9 Scripts and Functions](https://zsh.sourceforge.io/Doc/Release/Options.html#Scripts-and-Functions)                                                                                                                                                                                                                                         |
| [`ZLE`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-ZLE)                                    | ✅  | _(default for interactive)_               | [16.2.12 Zle](https://zsh.sourceforge.io/Doc/Release/Options.html#Zle)<br />[18.1 Description](https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html#Description-6)                                                                                                                                                                         |

These are some I had in my previous configuration.
I'm going to hang on the the ones marked with ✅.

| Options                                                                                                  |     | Notes                               | Section                                                                                                                                                                                                                             |
| -------------------------------------------------------------------------------------------------------- | --- | ----------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`NO_CASE_GLOB`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-CASEGLOB)                     | ✅  | case-insensitive globbing           | [16.2.3 Expansion and Globbing](https://zsh.sourceforge.io/Doc/Release/Options.html#Expansion-and-Globbing)                                                                                                                         |
| [`CDABLE_VARS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-CDABLEVARS)                    | ✅  | auto-prefix cd-dir with `~`         | [16.2.1 Changing Directories](https://zsh.sourceforge.io/Doc/Release/Options.html#Changing-Directories)<br />[17 Shell Builtin Commands](https://zsh.sourceforge.io/Doc/Release/Shell-Builtin-Commands.html#Shell-Builtin-Commands) |
| [`NO_CLOBBER`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-CLOBBER)                        | ✅  | require >\| to over-write file      | [16.2.6 Input/Output](https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput)                                                                                                                                         |
| [`CORRECT`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-CORRECT)                           | ✅  | try to correct spelling of commands | [16.2.6 Input/Output](https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput)                                                                                                                                         |
| [`GLOB_STAR_SHORT`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-GLOBSTARSHORT)             | ✅  | `**`&`***` mean `**/*`&`***/*`      | [16.2.3 Expansion and Globbing](https://zsh.sourceforge.io/Doc/Release/Options.html#Expansion-and-Globbing)                                                                                                                         |
| [`HASH_EXECUTABLES_ONLY`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HASHEXECUTABLESONLY) | ✴️  | can slow down hashing               | [16.2.6 Input/Output](https://zsh.sourceforge.io/Doc/Release/Options.html#Input_002fOutput)                                                                                                                                         |
| [`HIST_REDUCE_BLANKS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-HISTREDUCEBLANKS)       | ✅  | remove superfluous blanks           | [16.2.4 History](https://zsh.sourceforge.io/Doc/Release/Options.html#History)                                                                                                                                                       |
| [`MULTIOS`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-MULTIOS)                           | ✅  | allow multiple redirections         | [16.2.9 Scripts and Functions](https://zsh.sourceforge.io/Doc/Release/Options.html#Scripts-and-Functions)<br />[7.2 Multios](https://zsh.sourceforge.io/Doc/Release/Redirection.html#Multios)                                       |
| [`NUMERIC_GLOB_SORT`](https://zsh.sourceforge.io/Doc/Release/Options.html#index-NUMERICGLOBSORT)         | ✅  | sort glob results numerically       | [16.2.3 Expansion and Globbing](https://zsh.sourceforge.io/Doc/Release/Options.html#Expansion-and-Globbing)<br />[14.8.7 Glob Qualifiers](https://zsh.sourceforge.io/Doc/Release/Expansion.html#Glob-Qualifiers)                    |

I'm goiong to experiment with the implications of
setting `HASH_EXECUTABLES_ONLY`.
It can slow down hashing if there are a lot of commands on the path.
I don't know what it is good for.
I suppose, false hits that will do no harm.
