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
