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

## bcmd (brew commands) - list commands installed by a given package
##
bcmd(){
	find $HOMEBREW_PREFIX/{bin,sbin} \
		-maxdepth 1 -type l \
		-exec stat -f '%SN%SY' {} \; |
	awk -F'/| -> \.\.' \
		-v pkg=$1 \
		'$7=="Cellar"&&$8==pkg{print $5}' |
	sort
}

## bpkg (brew package) - print the package that provides a given command
##
bpkg(){
	find $HOMEBREW_PREFIX/{bin,sbin} \
		-name $1 \
		-maxdepth 1 -type l \
		-exec stat -f '%SN%SY' {} \; |
	awk -F'/| -> \.\.' \
		'{print $8}'
}

#%
#%%

