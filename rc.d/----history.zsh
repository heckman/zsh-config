# zsh sets things things
# this is what i had before, taken from:
# https://github.com/marlonrichert/zsh-launchpad/.config/zsh/rc.d/01-hist.zsh

# my previous history options are noted elsewhere
# (with the other shell options)


HISTFILE=$ZDOTDIR/.zsh_history

# Just in case: If the parent directory doesn't exist, create it.
[[ -d $HISTFILE:h ]] || mkdir -p $HISTFILE:h

# Max number of entries to keep in history file.
SAVEHIST=$(( 100 * 1000 ))      # Use multiplication for readability.

# Max number of history entries to keep in memory.
HISTSIZE=$(( 1.2 * SAVEHIST ))  # Zsh recommended value

alias h='history'
alias hg='history | grep --color=auto'
