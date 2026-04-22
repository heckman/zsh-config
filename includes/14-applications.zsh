#::: Applications
#    ============
#: Browsers
alias chrome='"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"'
alias firefox='/Applications/Firefox.app/Contents/MacOS/firefox'
alias odrive='python "$HOME/.odrive/bin/6808/odrive.py"'
#;
#: Editors
alias    typora='open -a Typora'
alias        tp='open -a Typora'
alias panwriter='open -a PanWriter'
alias        pw='open -a PanWriter'
alias        tm='/opt/homebrew/bin/mate'
#;

#: VS Code
# open VS Code for given directory
# using a workspace file if one exists
function c { local root="${1:-.}" workspacefile
	if workspacefile=$(
		find "$root" -maxdepth 1 -iname "*.code-workspace" |
			head -n 1 |
			grep .
		)
	then
		code "$workspacefile"
	else
		code "$root"
	fi
}

# open the current directory in VS Code
alias c.='c .'

# Open zsh config in VS Code
alias c.z='code $ZDOTDIR/*.code-workspace'
#;

#: iTerm
if [[ "$TERM_PROGRAM" == "iTerm.app" && -e "${ZDOTDIR}/.iterm2_shell_integration.zsh" ]]
then
	source "${ZDOTDIR}/.iterm2_shell_integration.zsh"
fi

function iterm() {
	if [[ -z $1 ]]; then
		osascript -l JavaScript 2>/dev/null >&2 << EOF
			Application("iTerm2").createWindowWithDefaultProfile()
EOF
# 		osascript 2>/dev/null << EOF
# 			tell application "iTerm2"
# 				create window with default profile
# 			end tell
# EOF
	elif [[ -z $2 ]]; then
		osascript -l JavaScript 2>/dev/null >&2 << EOF
			Application("iTerm2").createWindowWithProfile("$1")
EOF
# 		osascript 2>/dev/null << EOF
# 			tell application "iTerm2"
# 				create window with profile "$1"
# 			end tell
# EOF
	else
		local profile=$1; shift
		osascript -l JavaScript 2>/dev/null >&2 << EOF
			iterm=Application("iTerm2")
			window=iterm.createWindowWithProfile("$profile")
			iterm.write(window.currentSession,{text:"$@"})
EOF
	fi
}

# A function for use with iterm2 to open man pages
#
# This function specifies the window title as the host,
# and the absolutepath to the man page as the path
#
# In the iTerm2 profile that handles the `x-man-page` schema:
# - Command is set to 'Command': `/usr/bin/man $$PATH$$`
# - Title is set to 'Host'
#
# Note that the `x-man-page` schema is meant to follow a different format,
# and is customized here to suit the custom handler.
# The normal form for the schema is  `x-man-page://mysection/mypage`.
# There is also an 'apropos' variant that follows the pattern
# `x-man-page:///%@;type=a`, where I think `%@` is a search term.
#
function m(){
	local p h
	if case $# in
	1) p=$(man -w $1) || p=$(man -S ${1:e} -w ${1:r}) ;;
	2) p=$(man -S $1 -w $2) || p=$(man -S $2 -w $1) ;;
	*) set -- ; false ;;
	esac 2> /dev/null
	then
		# for a host/title like "rg(1)   opt.homebrew"
		h="${p:t:r}(${p:t:e})   ${${${${p%%/man*}%/share}//\//.}#.}"
		open "x-man-page://${h}/${p}"
	elif ((#>0))
	then
		echo "No manual entry for $@" >&2
		return 66
	else
		echo 'Usage: m manpage' >&2
		echo '       m manpage.section' >&2
		echo '       m manpage section' >&2
		echo '       m section manpage' >&2
		return 64
	fi
}

#;
#;;

function tab() {
	case "$(frontmost-app)" in
	iTerm2) osascript <<EOF
		tell application "iTerm2"
			tell current session of first window
				set newSession to (split vertically with same profile)
				tell newSession
					write text "${command}"
					select
				end tell
			end tell
		end tell
EOF
		;;
	*) echo "New tab function only works in iTerm.">&2
		;;
	esac
}
#;

#: joplin

function jp(){
	local token="$JOPLIN_API_TOKEN"
	local port=41184
	local delim
	if grep -q '\?' <<< "$1"; then delim='&'; else delim='?'; fi
	curl -s "http://localhost:${port}/$1${delim}token=${token}"
}

#;

#: Sourcetree
alias st='open -a sourcetree'
#;

#: HLedger
export HLEDGER_UI_EDITOR=cot
# LEDGER_FILE=/Users/erik/Personal/finances/Ledger/2025/2025.journal
export LEDGER_FILE=/Users/erik/Personal/finances/Ledger/current.journal
export HLEDGER_DIR=/Users/erik/Personal/finances/Ledger
# TIMEDIR=/Users/erik/Personal/finances/time
# TIMEDOT=/Users/erik/Personal/finances/time/time-2025.timedot
# TIMELOG=/Users/erik/Personal/finances/time/time-2025.journal

# use the bash comepletions because the zsh ones I found suck
# . /opt/homebrew/etc/bash_completion.d/hledger

#;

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
