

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



#: hledger
export HLEDGER_UI_EDITOR=cot
# LEDGER_FILE=/Users/erik/Personal/finances/Ledger/2025/2025.journal
export LEDGER_FILE=/Users/erik/Personal/finances/Ledger/current.journal
export HLEDGER_DIR=/Users/erik/Personal/finances/Ledger
#;

