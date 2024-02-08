#####
#%% Utilities
#:: Utilites
#   --------
#: info

if (( $+commands[info] )); then
	# no need to set INFOPATH as it is auto-generated from PATH
	alias infopaths="info --debug=2 --output=/dev/null |& awk -F'info: adding | to INFOPATH' 'NF==3{print \$2}'"
fi

#;
#: gawk

if (( $+commands[gawk] )); then
	# export -T creates a "tied" pair
	# export -U makes sure it's unique?
	export -UT AWKPATH awkpath
	awkpath=(
		.
		~/.local/share/awk(N)
		/opt/homebrew/share/awk(N)
		/usr/local/share/awk(N)
		/usr/share/awk(N)
	)
	alias awkpaths='echo ${(F)awkpath}'
fi

#;
#: ffzf

if (( $+commands[fzf] )) && [[ $- == *i* ]]; then
	source "/opt/homebrew/opt/fzf/shell/completion.zsh" 2> /dev/null
	source "/opt/homebrew/opt/fzf/shell/key-bindings.zsh"
fi

#;
#: direnv
eval "$(direnv hook zsh)"
#;
#;;


#% Core
function replace-command { # alias $1 to $2 (or $3 if $2 doesn't exist)
	if (( $+commands[$2] )); then
		alias $1="$2"
	elif [[ -v $3 ]]; then
		alias $1="$3"
	fi
}
# replace-command   grep   rg    egrep  # incompatible options
# replace-command   ls     lsd   'ls -G'
alias ls='ls -G'
# replace-command   df     duf
# replace-command   du     dust  # incompatible options
# replace-command   find   fd    # incompatible options
# replace-command   cat    bat
#%
#% Images
(( $+commands[sips] )) && function img-dim () {
	sips "$1" -g pixelWidth -g pixelHeight;
}
(( $+commands[inkscape] )) && alias svg2pdf='inkscape --export-type=pdf'
#%
#% MySql
alias mysql='/usr/local/mysql/bin/mysql -u root -p'
alias mysqlv='/usr/local/mysql/bin/mysql -u root -p --comments --force -vvv'
#%
#% Miscellaneous
alias shadow='figlet -f ANSI\ shadow'
#%
#% sha
alias sha='openssl sha1'
alias sha1='openssl sha1'
#%
#% ls
# alias lss='/bin/ls'
# alias lsg='ls -a1 | rg -i'
# alias ls1='ls -a1 | rg -v "^\.\.?$"'
# alias lsp='ls -a1 | rg -v "^\.\.?$" | sed "s#^#$PWD/#"'
# alias ls.='lsl -d .*'

alias lsc='/bin/ls'

alias lsa='ls -A'
alias lsl='ls -l'
alias lsal='ls -Al'
alias lsla='ls -Al'
alias lsg='ls -a1 | grep -i'
alias lsp='ls -A1 | sed "s#^#$PWD/#"'
alias ls.='ls -ld .*'
alias ls1='ls -A1'

alias l='lsal'
alias lb='/bin/ls'
alias lc='/bin/ls'
alias la='lsa'
alias ll='lsl'
alias lal='lsal'
alias lla='lsla'
alias lg='lsg'
alias lp='lsp'
alias l.='ls.'

if ls --version |& head -1 | grep -q lsd; then
	alias lt='ls --tree'
	alias lst='ls --tree'
	alias ltd='ls -d --tree'
	alias lstd='ls -d --tree'
	alias ldt='ls -d --tree'
	alias lsdt='ls -d --tree'
else
	alias lt='tree'
	alias lst='tree'
	alias ltd='tree -d'
	alias lstd='tree -d'
	alias ldt='tree -d'
	alias lsdt='tree -d'
fi
#%
#% git
# gs klobbers ghostscript--so don't use it
alias gt='git status'
alias ga='git add'
alias gaa='git add --all'
alias gm='git mv'
alias gmr='git merge'
alias gr='git reset HEAD'
alias gb='git branch'
alias gc='git commit'
alias gd='git diff'
alias gl='git log'
alias gco='git checkout '
alias gbd='git branch --edit-description'
alias gbs='git-branches'
alias git-root='git rev-parse --show-toplevel'
function git-branches(){
  while IFS= read -r branch; do
	starless_name=${branch##* }
	clean_name=${starless_name##  }
	description=`git config branch.${clean_name}.description`
	printf "%-20s %s\n" "$branch" "$description"
  done <<< "$(git branch --list)"
}
#%
#% clasp
alias ct="clasp status | /usr/bin/egrep -v '^└─ \.'"
alias cgo="clasp push && clasp open"
#%
#% find
alias f='find . -iname'
alias .f='find . -maxdepth 1 -type f'
alias .d='find . -maxdepth 1 -type d -not -name "."'
alias fu='find-up'
## find-up - searches parent dirs; opens in a subshell
function find-up() {
	( # subshell to preserve $PWD
		while [[ $PWD != / ]] ; do
			find "$PWD"/ -maxdepth 0 "$@"
			cd ..
		done
	)
}
#%
#% Homebrew
alias bi='brew info'
alias bls='brew list'
alias bwh='brew whence'
alias bs='brew search'
alias bup='brew upgrade'
alias bin='brew install'
alias bunin='brew uninstall'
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




