# adapted from:
# https://github.com/marlonrichert/zsh-launchpad/.config/zsh/rc.d/01-hist.zsh

HISTFILE=$ZDOTDIR/.zsh_history

# Just in case: If the parent directory doesn't exist, create it.
[[ -d $HISTFILE:h ]] || mkdir -p $HISTFILE:h

# Max number of entries to keep in history file.
SAVEHIST=$(( 100 * 1000 ))      # Use multiplication for readability.

# Max number of history entries to keep in memory.
HISTSIZE=$(( 1.2 * SAVEHIST ))  # Zsh recommended value

# include timestamp and duration in history
setopt EXTENDED_HISTORY

# Use modern file-locking mechanisms, for better safety & performance.
setopt HIST_FCNTL_LOCK

# Keep only the most recent copy of each duplicate entry in history.
setopt HIST_IGNORE_ALL_DUPS

# don't record lines starting with space
setopt HIST_IGNORE_SPACE

# don't record function definitions
setopt HIST_NO_FUNCTIONS

# remove blank lines from history
setopt HIST_REDUCE_BLANKS

# give a change to edit recalled command
setopt HIST_VERIFY

# Auto-sync history between concurrent sessions.
setopt SHARE_HISTORY

alias h='history'
alias hg='history | grep --color=auto'
