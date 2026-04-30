###: fzf
##
## fzf is baked into z4h, so I don't know if I need this file
## I might try tweaking the settings later.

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
