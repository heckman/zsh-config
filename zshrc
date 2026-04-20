#!/bin/zsh
# Not executable--shebang is for the editors
# adapted from https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/.zshrc

# This file is sourced for each interactive session

# might move these to an included file
# but it would have to be quite early
setopt NO_UNSET ERR_RETURN PIPE_FAIL
setopt EXTENDED_GLOB

# Wrapping everything an anonymous function
# lets us use local scoping.
() {
	typeset file=
	# <-> matches any number and (n) sorts numerically
	for file in $ZDOTDIR/rc.d/<->*.zsh(n)
	do
		# if file has two extensions,
		# the first one must match HOST or OSTYPE,
		# which is likely one of:
		# linux-gnu, darwin, freebsd, or openbsd.
		# :r trims the extension, then
		# :e trims everything except the extension
		case ${file:r:e} in
			''|$OSTYPE|$HOST) source $file;;
		esac
	done
} "$@"


#
