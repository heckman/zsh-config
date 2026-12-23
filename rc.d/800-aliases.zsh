#:: MISCELLANEOUS

# to run a fresh bare instance of zsh
alias zsh-f='/usr/bin/env -i PATH=/usr/bin:/bin zsh -f'

#: single-letter aliases
alias o='open'
alias v='view' # a custom function
alias c='code'
alias c.='c -r .'
alias c.z='code -r $ZDOTDIR/zsh-config.code-workspace'

#;

#: aliases to other frequently-used custom functions

alias bpkg='brew-package'
alias cdt='cd-target'
alias cdl='cd-target'
alias env='env-grep'
alias branches='git-branches'
alias hosts='ssh-hosts'

# usage: random [-u] [number-of-bytes]
# print random hexadecimal bytes (-u for uppercase) (default 20 bytes)
alias rand='(){xxd -plain ${2+${@:1:-1}} -len ${${@: -1}:-20} /dev/urandom}'

#;


#: sudo
alias rz='exec zsh'
alias sudoedit='VISUAL=vim sudo -e'


#: copy to clipboard and print to stdout
alias tcp='tee >(pbcopy)'
# this one also takes arguments
alias cpcat='(){ cat $@ | tee >(pbcopy) }'
#;


#: copy PWD
alias cwd='pwd | pbcopy'
#;

#: mime types
alias mime-type='file --mime-type --brief'
alias mime='file --mime --brief'
#;

#: case
alias upper='tr "[[:lower:]]" "[[:upper:]]"'
alias toupper=upper
alias lower='tr "[[:upper:]]" "[[:lower:]]"'
alias tolower=lower
#;



#: image tools
(( $+commands[inkscape] )) &&
alias svg2pdf='inkscape --export-type=pdf' ||
alias svg2pdf='echo Error: svg2pdf requires inkscape.>&2'

(( $+commands[sips] )) &&
alias img-dim='sips -g pixelWidth -g pixelHeight' ||
alias img-dim='echo Error: img-dim requires sips.>&2'
#;

#;;


#:: NAVIGATION
#----
# To be safe, use autocd only with paths starting with ~  .. or /

alias '..'='cd ..'
alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias .1='cd ..'
alias .2='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'

alias ,='cd ~; cd -P'
alias ~='cd ~'
alias -- --='cd -'
alias 1='cd -'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'

alias mkcd='(){ mkdir -p "$1" && cd "$1" }'


#;;


#:: COMMAND SHORTCUTS

#: pbcopy and pbpaste aliases for non-macOS
#----
if (( $+commands[pbcopy] ))
then : # no alias
elif (( $+commands[wl-copy] )) # Wayland
then
	alias pbcopy='wl-copy'
	alias pbpaste='wl-paste --trim-newline'
elif (( $+commands[xclip] )) # X11
then
	alias pbcopy='xclip -selection clipboard'
	alias pbpaste='xclip -selection clipboard -output'
elif (( $+commands[xsel] )) # X11
then
	alias pbcopy='xsel --clipboard --input'
	alias pbpaste='xsel --clipboard --output'
elif (( $+commands[clip.exe] )) # Windows
then
	alias pbcopy='clip.exe'
	alias pbpaste='powershell.exe -c Get-Clipboard'
fi

if [[ -n "$SSH_TTY" ]]
then
	(){
		local seq="\\e]52;c;\$(base64 | tr -d '\n')\\a"
		[[ -n "$TMUX" ]] && seq="\\ePtmux;\\e${seq//\\e/\\e\\e}\\e\\\\"
		aliases[pbcopy]="tee >(printf \"$seq\" >&2) | ${aliases[pbcopy]:-pbcopy}"
	}
fi

#;

#: eza & ls
#----
if (( $+commands[eza] ))
then

	alias l=' eza --long --no-user --no-permissions --time-style=relative --git --classify always --hyperlink --no-quotes --show-symlinks'
	alias ll='eza --long --group                    --time-style=long-iso --git --classify always --hyperlink --no-quotes --show-symlinks'
	alias llaa='ll --all'
	alias lla='llaa --ignore-glob=".DS_Store|.AppleDouble*"'
	alias laa='l --all'
	alias la='laa --ignore-glob=".DS_Store|.AppleDouble"'

	alias lld='ll --only-dirs'
	alias ld='l --only-dirs' # occludes /usr/bin/ld which is a linker

	alias lg='laa | grep -i'

	alias l1='eza --oneline --no-quotes --no-symlinks'
	# alias l='eza --oneline --no-quotes --show-symlinks --classify always --hyperlink'
	alias l.='l -d .*'
	alias ll.='ll -d .*'


	alias lt='l --sort age'
	alias lrt='l --sort time'
	alias llt='ll --sort age'
	alias llrt='ll --sort time'

	alias lat='la --sort age'
	alias lart='la --sort time'
	alias llat='lla --sort age'
	alias llart='lla --sort time'

	alias ltr='eza --tree'
	alias ltrd='eza --tree --only-dirs'
else
	alias ll='ls -l'
	alias llaa='ll -A'
	alias lla='ll -d .*(~.DS_Store|~.AppleDouble*) *' #! requires extended glob

	alias l='ls'
	alias laa='l -A'
	alias la='lla -d .*(~.DS_Store|~.AppleDouble*) *' #! requires extended glob

	alias lg='ls -A1 | grep -i'
	alias l1='ls -1'
	alias l.='l -d .*'
	alias ll.='ll -d .*'

	alias lt='l -t'
	alias lrt='l -rt'
	alias llt='ll -t'
	alias llrt='ll -rt'

	alias lat='la -t'
	alias lart='la -rt'
	alias llat='lla -t'
	alias llart='lla -rt'

	alias ltr='tree'
	alias ltrd='tree -d'
fi
#;

#: git
#----
## most of these are now defined in the ohmyzsh/git plugin
##
## my previous aliases are on the right side, for reference
#
#? marks change in alias name
#! marks change in alias definition

##      ga 'git add'
##     gaa 'git add --all'
##      gb 'git branch'
#!     gbd 'git branch --delete'  # formerly  'git branch --edit-description'
alias gbrs='git-branches'         # formerly   gbs
#!     gbs 'git bisect'           # formerly  'git-branches'
##     gco 'git checkout '
#?     grh 'git reset HEAD'       # formerly   gr
##      gc 'git commit --verbose'
##      gd 'git diff'
#!      gl 'git pull'             # formerly  'git log'
#?      gm 'git merge'            # formerly   gmr
#!      gm 'git merge'            # formerly  'git mv'
alias  gmv='git mv'               # formerly   gm
##     grt  'cd "$(git rev-parse --show-toplevel || echo .)"'
#?     gst  'git status'          # formerly   gt
alias  gtr='open -a sourcetree .'
#;

#: clasp
# alias ct="clasp status | /usr/bin/egrep -v '^└─ \.'"
# alias cgo="clasp push && clasp open"
#;

#: find
#----
alias f='find . -iname'
alias .f='find . -maxdepth 1 -type f'
alias .d='find . -maxdepth 1 -mindepth 1 -type d'
alias fu='find-up'
#;

#: ssh
# create an alias with the name of each configured host,
(){
	local host
	for host ($(ssh-hosts)) alias $host="ssh $host"
}
#;

#: homebrew
alias bi='brew info'
alias bls='brew list'
alias bwh='brew whence'
alias bs='brew search'
alias bup='brew upgrade'
alias binst='brew install'
alias bunin='brew uninstall'
alias buninst='brew uninstall'
alias bbin='/bin/ls "${HOMEBREW_PREFIX:-/opt/homebrew}/bin"'
#;

#: sourcetree
alias st='open -a sourcetree'
#;

#: figlet
alias figlet='figlet -d $XDG_DATA_HOME/figlet'
alias shadow='figlet -f ANSI\ shadow'
#;

#: 7zip
alias 7z='7zz'
#;

#: itunes-art
# shortcut to find album art
(( $+commands[itunes-art] )) &&
alias aart='itunes-art -s 600 -c ca -t album' ||
alias aart='echo Error: aart requires itunes-art.>&2'
#;

#:

#;;
