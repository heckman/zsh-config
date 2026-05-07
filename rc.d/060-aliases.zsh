

#:: MISCELLANEOUS

#: single-letter aliases
alias o='open'
alias v='view' # a custom function
alias c='code'
alias c.='c .'
alias c.z='code $ZDOTDIR'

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
	alias ll='eza --long --git --classify always --hyperlink --no-quotes --time-style=long-iso --show-symlinks'
	alias llaa='ll --all'
	alias laal=llaa
	alias lala=llaa
	alias lla='llaa --ignore-glob=".DS_Store|.AppleDouble*"'
	alias lal=lla

	alias l='ll --time-style=relative --no-user --no-permissions'
	alias laa='l --all'
	alias la='laa --ignore-glob=".DS_Store|.AppleDouble"'

	alias lsd='ll --only-dirs'
	alias ld='lsd' # occludes /usr/bin/ld which is a linker

	alias lg='laa | grep -i'

	alias l1='eza --oneline --no-quotes --no-symlinks'
	# alias l='eza --oneline --no-quotes --show-symlinks --classify always --hyperlink'

	alias lt='l --sort age'
	alias lrt='l --sort time'
	alias llt='ll --sort age'
	alias llrt='ll --sort time'

	alias ltr='eza --tree'
	alias ltrd='eza --tree --only-dirs'
else
	alias ll='ls -l'
	alias llaa='ll -A'
	alias laal=llaa
	alias lala=llaa
	alias lla='ll -d .*(~.DS_Store|~.AppleDouble*) *' #! requires extended glob
	alias lal=lla

	alias l='ls'
	alias laa='l -A'
	alias la='lla -d .*(~.DS_Store|~.AppleDouble*) *' #! requires extended glob

	alias lg='ls -A1 | grep -i'
	alias l1='ls -1'

	alias lt='l -t'
	alias lrt='l -rt'
	alias llt='ll -t'
	alias llrt='ll -rt'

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
# create an alias with the name of each configured host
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

#: itunes-art
# shortcut to find album art
(( $+commands[itunes-art] )) &&
alias aart='itunes-art -s 600 -c ca -t album' ||
alias aart='echo Error: aart requires itunes-art.>&2'
#;

#;;



#:: GLOBAL ALIASES
#      for common utilities

#  a lot of these are gathered from places like:
#  https://grml.org/zsh/zsh-lovers.html
#  https://github.com/seebi/zshrc/blob/master/aliases.zsh
#  which references zsh buch s.82 (z.B. find / ... NE)
#    and http://rayninfo.co.uk/tips/zshtips.html

# not alias but where do I put it?
alias ag='alias | grep -E'

#: count
alias -g CL='| wc -l'
#;

#: pbcopy
# pbcopy should be aliased elswhere as necessary
alias -g C='| tee >(pbcopy)'
#;

#: fmt
# format text too specified length
alias -g F=' | fmt -'
#;

#: json
# run through jq to pretty print json
alias -g J='| jq'
#;

#: grep -E
alias -g G='| grep -E'
alias -g GI='| grep -E -i'
alias -g GV='| grep -E -v'
alias -g GIV='| grep -E -iv'
alias -g GVI='| grep -E -iv'
alias -g EG='|& grep -E'
alias -g EGI='|& grep -E -i'
alias -g EGV='|& grep -E -v'
alias -g EGIV='|& grep -E -iv'
alias -g EGVI='|& grep -E -iv'
#;

#: head
alias -g H='| head'
alias -g H1='| head -1'
alias -g HL='| head -20'
alias -g EH='|& head'
alias -g EH1='|& head -1'
alias -g EHL='|& head -20'
#;

#: less
alias -g L='| less'
alias -g LS='| less -S'
alias -g EL='|& less'
alias -g ELS='|& less -S'
#;

#: more, most
# alias -g M='| more'
# alias -g MM='| most'
# alias -g EM='|& more'
# alias -g EMM='|& most'
#;

#: /dev/null
alias -g N='/dev/null'   # Null
alias -g NS='>/dev/null' # No Stdout
alias -g NE='2>/dev/null' # No stdErr
alias -g NO='&>/dev/null' # No Output
#;

#: sort
alias -g SN='| sort -n' # Sort-Number
alias -g SR='| sort -r' # Sort-Reverse
alias -g SS='| sort -s' # Sort-Stable
alias -g SU='| sort -u' # Sort-Unique
#;

#: tail
alias -g T='| tail'
alias -g T1='| tail -1'
alias -g TL='| tail -20'
alias -g ET='|& tail'
alias -g ET1='|& tail -1'
alias -g ETL='|& tail -20'
#;

#: xargs
alias -g X='| xargs'
alias -g XG='| xargs grep -E'
alias -g X0='| xargs -0'
alias -g X0G='| xargs -0 grep -E'
#;

#: miscellaneous
#;

#: unused
# for now, from https://grml.org/zsh/zsh-lovers.html
# alias -g D="DISPLAY=:0.0"
# alias -g ED="export DISPLAY=:0.0"
# alias -g F=' | fmt -'
# alias -g Sk="*~(*.bz2|*.gz|*.tgz|*.zip|*.z)"
# alias -g NS='| sort -n'
# alias -g PIPE='|'
# alias -g R=' > /c/aaa/tee.txt '
# alias -g VM=/var/log/messages
#;


alias -g P='echo ${PWD:t}' # tail of pwd

#;;


