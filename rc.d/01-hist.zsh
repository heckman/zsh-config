#!/bin/zsh
# Not executable--shebang is for the editors
# adapted from https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/rc.d/01-hist.zsh

###
### History

### Set this up first(ish), as
### everything before is prehistory.

######### MOVE THIS ESLEWHERE (EARLIER FILE--PREHISTORY!)
#
# Enable additional glob operators. (Globbing = pattern matching)
# https://zsh.sourceforge.io/Doc/Release/Expansion.html#Filename-Generation
setopt EXTENDED_GLOB


# MR's original records history to iCloud, when available.
# I'm not goint to do that, but might add it back in at some point.
HISTFILE=${XDG_DATA_HOME:=~/.local/share}/zsh/history

# Just in case: If the parent directory doesn't exist, create it.
# (Think head for :h as it drops its tail (filename)
[[ -d $HISTFILE:h ]] || mkdir -p $HISTFILE:h

# Max number of entries to keep in history file.
SAVEHIST=$(( 10 * 1000 ))      # Use multiplication for readability.

# Max number of history entries to keep in memory.
HISTSIZE=$(( 1.2 * SAVEHIST ))  # Zsh recommended value

# include timestamp and duration in history
setopt EXTENDED_HISTORY

# Use modern file-locking mechanisms, for better safety & performance.
setopt HIST_FCNTL_LOCK

# Keep only the most recent copy of each duplicate entry in history.
setopt HIST_IGNORE_ALL_DUPS

# omit lines starting with space
setopt HIST_IGNORE_SPACE

# don't
# omit record function definitions
unsetopt HIST_NO_FUNCTIONS

# remove blank lines from history
setopt HIST_REDUCE_BLANKS

# give a change to edit recalled command
setopt HIST_VERIFY

# don't
# auto-sync history between concurrent sessions.
unsetopt SHARE_HISTORY

alias h='history'
alias hg='history | grep --color=auto'
