#####
#%% Utilities

#% Homebrew
alias bi='brew info'
alias bls='brew list'
alias bwh='brew whence'
alias bs='brew search'
alias bup='brew upgrade'
alias binst='brew install'
alias bunin='brew uninstall'
alias buninst='brew uninstall'
alias bbin='/bin/ls "${HOMEBREW_PREFIX:-/opt/homebrew}/bin"'

## bcs (brew command list) - list commands installed by a given package
##
## assumes filenames do not contain an @ (at sign)
bcs(){
	for p in "$@"; do
		/bin/ls -lFD @ "${HOMEBREW_PREFIX:-/opt/homebrew}/bin" |
			/usr/bin/awk -F '@ ' '
				/Cellar\/'"$p"'\//{
					sub(/^.*\/Cellar\//,"",$3)
					sub(/\/.*$/,"",$3)
					print $2 "\t" $3
				}
			'
	done |
		/usr/bin/sort
}
#%
#%%

