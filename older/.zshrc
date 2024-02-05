
# setopt nobeep               # the OPEN_PLAN_OFFICE_NO_VIGILANTE_ATTACKS option
setopt nocaseglob           # case-insensitive globbing
setopt extendedglob         # provides extra clever glob patterns
setopt autocd               # change directory without `cd`
setopt cdablevars           # change to directory in variable
setopt interactivecomments  # allow comments on the command line
setopt multios              # allow multiple pipes
setopt correct              # try to correct spelling of commands
# setopt correctall           # try to correct spelling of all arguments
setopt extendedhistory      # include timestamp and duration in history
setopt sharehistory         # share history between all sessions.
setopt histverify           # give a change to edit recalled command
setopt histfindnodups       # ignore duplicates when searching history
setopt histreduceblanks     # remove blank lines from history
setopt histignorespace      # don't record lines starting with space
setopt histnofunctions      # don't record function definitions


HISTSIZE=10000
SAVEHIST=$HISTSIZE
HISTFILE=${ZDOTDIR:-$HOME}/.zhistory




fpath=(${ZDOTDIR:-$HOME}/functions $fpath)
autoload $ZDOTDIR/functions/*

export PAGER='/usr/bin/less'


if [[ -n "$SSH_CONNECTION" ]]; then
  export EDITOR='vim'
else
  export EDITOR='/usr/local/bin/mate -w'
fi
export VISUAL=$EDITOR


typeset -U path
path=($HOME/bin $HOME/.local/bin /usr/local/bin $path)

export PROMPT=' %1~ %# ' # let iterm integration do the fancy stuff


#### FIG ENV VARIABLES ####
# [ -s ~/.fig/fig.sh ] && source ~/.fig/fig.sh
#### END FIG ENV VARIABLES ####


# Source aliases
if [[ -r ${ZDOTDIR:-$HOME}/.aliasrc ]]; then
  source ${ZDOTDIR:-$HOME}/.aliasrc
fi


# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
export PATH=$PATH:$HOME/.rvm/bin
[[ -s $HOME/.rvm/scripts/rvm ]] && source $HOME/.rvm/scripts/rvm # Load RVM into a shell session *as a function*

source ~/.iterm2_shell_integration.zsh

