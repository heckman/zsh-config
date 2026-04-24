##
##  pz plugin manager
##

# setup pz
PZ_PLUGIN_HOME="${ZDOTDIR:-~/.config/zsh}/plugins"
[[ -d $PZ_PLUGIN_HOME/pz ]] ||
	git clone --single-branch --branch pz \
		https://github.com/mattmc3/antidote.git \
		$PZ_PLUGIN_HOME/pz
source $PZ_PLUGIN_HOME/pz/pz.zsh

# set any plugin options
#
#

# source plugins from github
pz source zsh-users/zsh-autosuggestions
pz source zsh-users/zsh-history-substring-search
pz source zsh-users/zsh-completions
pz source zsh-users/zsh-syntax-highlighting

# source ohmyzsh plugins
# pz source ohmyzsh/ohmyzsh plugins/command-not-found # seems to work without the plugin?
pz source ohmyzsh/ohmyzsh plugins/extract
pz source ohmyzsh/ohmyzsh plugins/git
[[ $OSTYPE == 'darwin'* ]] &&
	pz source ohmyzsh/ohmyzsh plugins/macos


# set your prompt
# pz prompt sindresorhus/pure
