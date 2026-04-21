#!/bin/zsh
# Not executable--shebang is for the editors
# adapted from https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/rc.d/02-dirs.zsh

###
### Named directories

### Name all theXDG dirs, to start
###

# If the named_dirs array already exists,
# the values below are prepended to it.
#
# Values are in the form `[hash][.variable] directory`
# where both `hash` and `.variable` cannot both be omited.
#
# Later settings override earlier ones.
#
# Variables are resolved first, then hashes, so that
# each hash is assigned to the last definition
# of the variable, if one is specified.
#
# rememer words are split here as it is an array
typeset -a named_dirs
named_dirs=(
# entries are in the form:
#
#	  hash:VARIABLE_NAME       path
#
# where either `hash` or `:VARIABLE` may be omited, but not both.
#
#
	# default locations for official XDG dirs
	  conf:XDG_CONFIG_HOME     $HOME/.config
	  data:XDG_DATA_HOME       $HOME/.local/share
	 state:XDG_STATE_HOME      $HOME/.local/state
	 cache:XDG_CACHE_HOME      $HOME/.cache

	# typical location for this unnoficial one
	   bin:XDG_BIN_HOME        $HOME/.local/bin

	# typical locations for user.dirs
	     k:XDG_DESKTOP_DIR     $HOME/Desktop
	     d:XDG_DOCUMENTS_DIR   $HOME/Documents
	     y:XDG_DOWNLOAD_DIR    $HOME/Downloads
	     m:XDG_MUSIC_DIR       $HOME/Music
	     p:XDG_PICTURES_DIR    $HOME/Pictures
	   pub:XDG_PUBLICSHARE_DIR $HOME/Public
	     w:XDG_PROJECTS_DIR    $HOME/Projects
	     t:XDG_TEMPLATES_DIR   $HOME/Templates
	     v:XDG_VIDEOS_DIR      $HOME/Videos

	# other named directories I like to use
	     r:REPOS               $HOME/Repos
	     l:                    $HOME/.local
	     z:                    $ZDOTDIR

	# previously defined values, which take precedence
	"${(@)named_dirs}"
)
# set the environment variables
typeset key= dir=
for key dir ( $named_dirs )
	[[ -n ${key#*:} ]] && export ${key#*:}=$dir

# set the directory hashes
for key dir ( $named_dirs )
	[[ -n ${key%:*} ]] && hash -d ${key%:*}=${(P)${key#:*}:-$dir}

unset key dir
:
