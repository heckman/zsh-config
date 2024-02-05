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
alias mnrva='iterm mnrva'
function iterm() {
	if [[ -v 1 ]]; then
		osascript 2>/dev/null << EOF
			tell application "iTerm2"
				create window with profile "$1"
			end tell
EOF
	else
		osascript 2>/dev/null << EOF
			tell application "iTerm2"
				create window with default profile
			end tell
EOF
	fi
}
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

