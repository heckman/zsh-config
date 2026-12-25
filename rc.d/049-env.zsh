

export LANG="en_CA.UTF-8"
export LC_ALL="en_CA.UTF-8"

typeset -a editors=(code cot mate nvim)
export EDITOR='vim'

# Disable pagers when stdout is not a terminal (e.g., Cline commands, scripts, pipes)
if [[ -o interactive ]]
then
	export PAGER='less'
else
	export PAGER=cat
	export GIT_PAGER=cat
fi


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

#: sops
# for encrypting files with sops, useful for secrets in git repose, etc.
# See https://github.com/mozilla/sops
#
# private keys for recipients in files:  ~/.config/sops/age/keys.txt ~/.ssh/id_ed25519
export SOPS_AGE_RECIPIENTS="age1qt9g89nx8y2dyglnmlt670jn05y3u6lk3tsaejjpnj4cwjzv9uvqlevesq,ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID5e5kCt+vtiPBxsHt1N1nSpsOM4HwCDOov1+yzbZy+E erik@domo-20251105"
#;


#: goku
# goku composes karabiner elements settings using an edn file,
# unfortunately, its default location is annoying (~/.config/karabiner.edn)
# I put it with karabiner's config, because I wont remember the name 'goku' later
export GOKU_EDN_CONFIG_FILE="$XDG_CONFIG_HOME/karabiner/karabiner.edn"
#;
