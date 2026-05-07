

export LANG="en_CA.UTF-8"
export LC_ALL="en_CA.UTF-8"

typeset -a editors=(code cot mate nvim)
export EDITOR='vim'
export PAGER='less'


if [[ -z ${SSH_CONNECTION-} ]] && [[ $OSTYPE == 'darwin' ]]
then
	typeset c
	for c ($editors) {
		(( $+commands[command_name] )) && {
			EDITOR=$c
			break
		}
	}
fi

export VISUAL=$EDITOR



#: history -- most history settings handled internally by z4h
HISTFILE=$ZDOTDIR/private/.zsh_history
# # Just in case: If the parent directory doesn't exist, create it.
[[ -d $HISTFILE:h ]] || mkdir -p $HISTFILE:h

# # Max number of entries to keep in history file.
# SAVEHIST=$(( 100 * 1000 ))      # Use multiplication for readability.
# # Max number of history entries to keep in memory.
# HISTSIZE=$(( 1.2 * SAVEHIST ))  # Zsh recommended value
#;

#: hledger
export HLEDGER_UI_EDITOR=cot
# LEDGER_FILE=/Users/erik/Personal/finances/Ledger/2025/2025.journal
export LEDGER_FILE=/Users/erik/Personal/finances/Ledger/current.journal
export HLEDGER_DIR=/Users/erik/Personal/finances/Ledger
#;

