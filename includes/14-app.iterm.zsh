#::: Applications
#    ============

#: iTerm
test -e "${ZDOTDIR}/.iterm2_shell_integration.zsh" && source "${ZDOTDIR}/.iterm2_shell_integration.zsh"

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

#;;;
