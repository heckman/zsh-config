#!/bin/zsh
# Not executable--shebang is for the editors
# adapted from https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/.zshrc

# This file is sourced for each interactive session

# This is for safety,
# we will disable it around problematic functions.
setopt NO_unset

# Wrapping everything an anonymous function
# lets us use local scoping within.
() {
	typeset file=
	# <-> matches any number and (n) sorts numerically
	for file ( $ZDOTDIR/rc.d/<->*.zsh(n) )
		# files must start with a number
		# if a file hase more than one extension
		# this first one must match HOST or OSTYPE	
		case ${file:r:e} {
			''|$OSTYPE|$HOST) source $file;;
		}
} "$@"

# We have to tolerate unset variables
# othewise we see these at the prompt:
# .znap.prompt.precmd:19: widgets[zle-$hook]: parameter not set
# .zcolors.precmd:4: sg: parameter not set
# .autocomplete:async:save-state:1: curcontext: parameter not set
setopt UNSET
