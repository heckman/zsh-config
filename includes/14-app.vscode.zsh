#::: Applications
#    ============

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
alias c.z='code $ZDOTDIR'
# alias c.z='code $ZDOTDIR/*.code-workspace'
#;

#;;;
