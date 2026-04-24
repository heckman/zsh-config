#####
#%% Utilities
#:: Utilites


#: wine
export WINEPREFIX="$XDG_DATA_HOME"/wine
#;

#: wget
alias wget="wget --hsts-file=\"$XDG_STATE_HOME/wget-hsts\""
#;

#: tldr
export TLDR_CACHE_DIR="$XDG_CACHE_HOME"/tldr
#;

#: subversion
alias svn="svn --config-dir \"$XDG_CONFIG_HOME/subversion\""
#;

#: sqlite
export SQLITE_HISTORY="$XDG_CACHE_HOME"/sqlite_history
#;

#: openSSL
RANDFILE="$XDG_CONFIG_HOME"/openssl/rnd
#;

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
#: fzf

if (( $+commands[fzf] )) && [[ $- == *i* && -t 1 ]]
then
	for base_dir (
		/opt/homebrew/opt/fzf(N)
		/usr/local/opt/fzf(N)
		/usr/share/fzf(N)
	) {
		source "$base_dir/shell/completion.zsh" 2> /dev/null
		source "$base_dir/shell/key-bindings.zsh" 2> /dev/null
		break
	}
fi

# export FZF_TMUX=0  # default: 0
# export FZF_TMUX_OPTS='-d 40%'  # default: '-d 40%'
# export FZF_COMPLETION_OPTS=''  # default: empty

export FZF_COMPLETION_TRIGGER='..'  # default: '**'

export FZF_DEFAULT_OPTS="
	--style full
	--prompt '∷ '
	--pointer '▶'
"
export FZF_COMPLETION_DIR_COMMANDS="cd pushd rmdir tree"
export FZF_DEFAULT_COMMAND="fd"
export FZF_ALT_C_COMMAND="fd --type directory --follow"
export FZF_ALT_C_OPTS="
	--preview 'tree -C {}'
	--height 100%
"

export FZF_CTRL_T_COMMAND="fd --type=file --follow"
export FZF_CTRL_T_OPTS="
	--bind 'ctrl-o:execute(open {})'
	--bind 'alt-enter:become(open {})'
	--preview 'ctpv {} \$FZF_PREVIEW_COLUMNS \$FZF_PREVIEW_LINES'
	--bind 'ctrl-/:change-preview-window(down|hidden|)'
	--height 100%
"
# --layout reverse \
# --border horizontal \
# --border-label='select file' \
# --preview-window=border-block \
# --marker '⇒' \
# --separator '—' \
# --scrollbar '│' \
# --info right \
# "


# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal
# - See the source code (completion.{bash,zsh}) for the details.
_fzf_compgen_path() {
	fd --hidden --follow --exclude ".git" . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
	fd --type directory --hidden --follow --exclude ".git" . "$1"
}

#;
#: direnv
eval "$(direnv hook zsh | sed 's/^_direnv_hook()/__direnv_hook()/' )"
# disable direnv for certain directories
_direnv_hook() {
	case "$PWD" in
	/Users/erik/Cloud/*) ;;
	*) __direnv_hook "$@" ;;
	esac
}
#;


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
# alias mysql='/usr/local/mysql/bin/mysql -u root -p'
# alias mysqlv='/usr/local/mysql/bin/mysql -u root -p --comments --force -vvv'
#%
#% Miscellaneous
alias shadow='figlet -f ANSI\ shadow'
#%
#% sha
alias sha='openssl sha1'
alias sha1='openssl sha1'
#%
#% ls, lsd
# alias lb='/bin/ls'
# alias lc='/bin/ls'
# alias lsc='/bin/ls'


# alias lsa='ls -A'
# alias lsl='ls -l'
# alias lsal='ls -Al'
# alias lsla='ls -Al'
# alias lsg='ls -a1 | grep -i'
# alias lsp='ls -A1 | sed "s#^#$PWD/#"'
# alias ls.='ls -ld .*'
# alias ls1='ls -A1'

# if ls --version |& head -1 | grep -q lsd; then
# 	alias lst='ls --tree'
# 	alias lstd='ls -d --tree'
# 	alias lsdt='ls -d --tree'
# else
# 	alias lst='tree'
# 	alias lstd='tree -d'
# 	alias lsdt='tree -d'
# fi

# alias l='ls'
# alias la='lsa'
# alias ll='lsl'
# alias lal='lsal'
# alias lla='lsal'
# alias lg='lsg'
# alias lp='lsp'
# alias l.='ls.'
# alias l1='ls1'
# alias lt='lst'
# alias ldt='lsdt'
# alias lstd='lstd'

#%
#% eza/exa
# replaces ls aliases

alias ll='eza --long --classify always --hyperlink --no-quotes --time-style=long-iso --show-symlinks'
alias llaa='ll --all'
alias lla='llaa --ignore-glob=".DS_Store|.AppleDouble*"'
alias lal=lla
alias laal=llaa

alias l='ll --time-style=relative --no-user --no-permissions'
alias laa='l --all'
alias la='laa --ignore-glob=".DS_Store|.AppleDouble"'

alias lg='laa --git'

alias l1='eza --oneline --no-quotes --no-symlinks'
# alias l='eza --oneline --no-quotes --show-symlinks --classify always --hyperlink'

alias lrt='l --sort time'
alias lt='l --sort age'
alias llrt='ll --sort time'
alias llt='ll --sort age'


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
#% JXA -javascript-for-automation
alias jaxi='echo "COPY/PASTE:"; echo "ObjC.import(\"stdlib\")"; echo "var app = Application.currentApplication();app.includeStandardAdditions = true"; /usr/bin/osascript -il JavaScript'
#%



#: android
export ANDROID_USER_HOME="$XDG_DATA_HOME"/android
alias adb="HOME=\"$ANDROID_USER_HOME\" adb"

#;

#: docker
export DOCKER_CONFIG="$XDG_CONFIG_HOME"/docker
#;

#: tensorflow
# previously used the default: ~/.keras
export KERAS_HOME="$XDG_CONFIG_HOME"/keras
#;
