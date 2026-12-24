# Personal Zsh configuration file. It is strongly recommended to keep all
# shell customization and configuration (including exported environment
# variables such as PATH) in this file or in files sourced from it.
#
# Documentation: https://github.com/romkatv/zsh4humans/blob/v5/README.md.

if [[ -o interactive && -t 1 && -f $ZDOTDIR/splash/splash.zsh ]] {
	source $ZDOTDIR/splash/splash.zsh
}

# Periodic auto-update on Zsh startup: 'ask' or 'no'.
# You can manually run `z4h update` to update everything.
zstyle ':z4h:' auto-update      'no'
# Ask whether to auto-update this often; has no effect if auto-update is 'no'.
zstyle ':z4h:' auto-update-days '28'

# Keyboard type: 'mac' or 'pc'.
zstyle ':z4h:bindkey' keyboard  'mac'

# Don't use tmux. Maybe try it out later...
# > I thought leaving this out would turn it off,
# > but it still seems to be using tmux,
# > perhaps it does whenever it is available?
# zstyle ':z4h:' start-tmux command tmux -u new -A -D -t z4h


# This disables tmux entirely
zstyle ':z4h:' start-tmux no

# Whether to move prompt to the bottom when zsh starts and on Ctrl+L.
# zstyle ':z4h:' prompt-at-bottom 'yes'
# prompt-at-bottom only works with tmux, so make this alias,
alias clear=z4h-clear-screen-soft-bottom

# Mark up shell's output with semantic information.
zstyle ':z4h:' term-shell-integration 'yes'

# Right-arrow key accepts one character from
# command autosuggestions rather than the entire thing (default)
# zstyle ':z4h:autosuggestions' forward-char 'partial-accept'

# Recursively traverse directories when TAB-completing files.
zstyle ':z4h:fzf-complete' recurse-dirs 'yes'

# TAB will accept completion and reopen completions menu
zstyle ':z4h:fzf-complete' fzf-bindings tab:repeat

# Enable direnv to automatically source .envrc files.
zstyle ':z4h:direnv'         enable 'yes'
# Show "loading" and "unloading" notifications from direnv.
zstyle ':z4h:direnv:success' notify 'yes'

# Enable ('yes') or disable ('no') automatic teleportation of z4h over
# SSH when connecting to these hosts.
# zstyle ':z4h:ssh:example-hostname1'   enable 'yes'
# zstyle ':z4h:ssh:*.example-hostname2' enable 'no'
# The default value if none of the overrides above match the hostname.
zstyle ':z4h:ssh:*'                   enable 'no'

# Send these files over to the remote host when connecting over SSH to the
# enabled hosts.
# zstyle ':z4h:ssh:*' send-extra-files '~/.nanorc' '~/.env.zsh'

# Clone additional Git repositories from GitHub.
#
# This doesn't do anything apart from cloning the repository and keeping it
# up-to-date. Cloned files can be used after `z4h init`. This is just an
# example. If you don't plan to use Oh My Zsh, delete this line.
z4h install ohmyzsh/ohmyzsh || return
z4h install heckman/macOS-alias-utils || return

# fpath needs to be set before `z4h init`
# inlcude some likely priority locations
typeset -U fpath
typeset -ga mise_roots
(( $+commands[mise] )) && mise_roots=(${(f)"$(mise where 2>/dev/null)"})

fpath=(
	$ZDOTDIR/functions(N) # personal functions (all autoloaded)
	$ZDOTDIR/functions/*(N/) # imported from plugins (all autoloaded)
	~/.local/share/zsh/site-functions(N)
	${^mise_roots}/{share/zsh/site-functions,share/zsh/vendor-completions,completions,functions}(N/)
	$HOMEBREW_PREFIX/share/zsh-completions(N)
	$fpath
)

# additional mac-specific functions
[[ $OSTYPE == 'darwin'* ]] && fpath=(
	$ZDOTDIR/functions.darwin(N)
	$ZDOTDIR/functions.darwin/*(N/)
	$fpath
)


# Install or update core components (fzf, zsh-autosuggestions, etc.) and
# initialize Zsh. After this point console I/O is unavailable until Zsh
# is fully initialized. Everything that requires user interaction or can
# perform network I/O must be done above. Everything else is best done below.
z4h init || return


### Example code follows

# Extend PATH.
# path=(~/bin(N) $path)

# Export environment variables.
# export GPG_TTY=$TTY

# Source additional local files if they exist.
# z4h ource ~/.env.zsh


# Use additional Git repositories pulled in with `z4h install`.
#
# Examples:
# z4h source ohmyzsh/ohmyzsh/lib/diagnostics.zsh  # source an individual file
# z4h load   ohmyzsh/ohmyzsh/plugins/emoji-clock  # load a plugin

z4h load ohmyzsh/ohmyzsh/plugins/extract
z4h load ohmyzsh/ohmyzsh/plugins/git
# [[ $OSTYPE == 'darwin'* ]] && z4h load ohmyzsh/ohmyzsh/plugins/macos

# Four more that I normally use, which z4h loads automatically
#   zsh-users/zsh-autosuggestions
#   zsh-users/zsh-history-substring-search
#   zsh-users/zsh-completions
#   zsh-users/zsh-syntax-highlighting


# Define key bindings.
# z4h bindkey undo Ctrl+/    Shift+Tab    # undo the last command line change
# z4h bindkey redo Option+/               # redo the last undone command line change

# z4h bindkey z4h-cd-back    Shift+Left   # cd into the previous directory
# z4h bindkey z4h-cd-forward Shift+Right  # cd into the next directory
# z4h bindkey z4h-cd-up      Shift+Up     # cd into the parent directory
# z4h bindkey z4h-cd-down    Shift+Down   # cd into a child directory

# Autoload functions.
# autoload -Uz zmv

# Define functions and completions.
# function md() { [[ $# == 1 ]] && mkdir -p -- "$1" && cd -- "$1" }
# compdef _directories md

# Define named directories: ~w <=> Windows home directory on WSL.
# [[ -z $z4h_win_home ]] || hash -d w=$z4h_win_home

# Define aliases.
# alias tree='tree -a -I .git'

# Add flags to existing aliases.
# alias ls="${aliases[ls]:-ls} -A"

# Set shell options: http://zsh.sourceforge.net/Doc/Release/Options.html.
# setopt glob_dots     # no special treatment for file names with a leading dot
# setopt no_auto_menu  # require an extra TAB press to open the completion menu



() {
	# for me, should be one of: darwin linux bsd
	local ostype=${(L)OSTYPE%%[-0-9]*}
	[[ $ostype == *bsd ]] && ostype=bsd
	local hostname=${$(hostname -s)%%-<->}
	# this should be set but we will make sure because we use it
	setopt extended_glob

	# autoload personal functions, and ones extracted from plugins
	# filtered on ostype and hostname
	autoload -Uz $ZDOTDIR/functions(|.*$ostype*|.*$hostname*)/^_*(N.:t)
	autoload -Uz $ZDOTDIR/functions(|.*$ostype*|.*$hostname*)/**/^_*(N.:t)

	# <-> matches any number and (n) sorts numerically
	#
	# files must start with a number if a file hase more than one
	# extension the first one must contain either hostname or ostype
	#
	# we can't use `z4h source` here because it seems to encapsulate
	# each file such that variables defined in one are not available
	# in the next
	local f=
	for f ( $ZDOTDIR/rc.d/<->[^.]#(|.*$ostype*|.*$hostname*).zsh(Nn) )
		source $f

} "$@"

# automated additons to this file will be ignored
return

