

export CODE_WORKSPACES='
mozo       	mozo:/home/erik/mozo.code-workspace
docker-mozo	mozo:/home/erik/projects/docker-mozo/docker-mozo.code-workspace
dotlocal	mozo:/home/erik/projects/dotlocal/
scripts-mozo	mozo:/home/erik/projects/scripts-mozo/scripts-mozo.code-workspace
txq        	mozo:/home/erik/projects/txq/txq.code-workspace
z		~p/zsh-config/zsh-config.code-workspace
'

if [[ $TERM_PROGRAM == 'vscode' ]] {
code-workspace(){
	local -A workspaces=(${=CODE_WORKSPACES})
	[[ -n ${1-} ]] && (( ${+workspaces[$1]} )) || {
		print -u2 "Error: '$1' is not a code workspace."
		return 2
	}
	local target=${workspaces[$1]}
	local target_host=${target%%:*} target_path=${target##*:}
	[[ $target != *:* || $target_host == ${HOST%[.-]*} ]] || {
		print -u2 "Error: $target is not a local workspace."
		return 2
	}
	code -r $target_path
}
} elif [[ -n ${SSH_CONNECTION-} ]] {
code-workspace(){
	print -u2 "Error: can't open a vs-code workspace through an SSH connection."
	return 1
}
} elif (( $+commands[code] )) {
code-workspace(){
	local -A workspaces=(${=CODE_WORKSPACES})
	[[ -n ${1-} ]] && (( ${+workspaces[$1]} )) || {
		print -u2 "Error: '$1' is not a code workspace."
		return 2
	}
	local target=${workspaces[$1]}
	local target_host=${target%%:*}
	local target_path=${target##*:}
	if [[ $target != *:* || $target_host == ${HOST%[.-]*} ]] {
		code ${~target_path}
	} else {
		code --file-uri vscode-remote://ssh-remote+$target_host$target_path
	}
}
} else {
code-workspace(){
	print -u2 "Error: command 'code' not found.."
	return 1
}
}

alias cw='code-workspace'
