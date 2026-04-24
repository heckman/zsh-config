#::: Named Directories
#    ====
#
# Set these early, because it affects how dirs are displayed and printed.

# Hashes a dir, and optionally sets a variable to it
# usage:  _hash_dir  hash_name  path_to_directory  [variable_name]
function _hash_dir(){
	if [[ -d $2 ]]
	then # don't do anything if the directory doesn't exist
		hash -d $1=$2
		if [[ -n $3 ]]
		then # set variable if specified
			eval "export $3=$2"
		fi
	fi
}

#:: Direcotry hashes
#   ----------------

#: XDG dirs
# Explicit definitions allow them to be used elsewhere
# (They also remind me what the standards are)
_hash_dir   data    ~/.local/share  XDG_DATA_HOME
_hash_dir   config  ~/.config       XDG_CONFIG_HOME
_hash_dir   state   ~/.local/state  XDG_STATE_HOME
_hash_dir   cache   ~/.cache        XDG_CACHE_HOME
# _hash_dir   run     ~/.run          XDG_RUNTIME_DIR  # not a default?

# set the default if nothing else is set
[[ -v XDG_DATA_DIRS ]] || export XDG_DATA_DIRS='/usr/local/share:/usr/share'

[[ -d '/opt/homebrew/share' ]] && XDG_DATA_DIRS='/opt/homebrew/share:'$XDG_DATA_DIRS

#;

#: Other, less-standardized, "XDG" dirs from user-dirs.dirs
_hash_dir   k    ~/Desktop     XDG_DESKTOP_DIR
_hash_dir   dk   ~/Desktop     XDG_DESKTOP_DIR
_hash_dir   y    ~/Downloads   XDG_DOWNLOAD_DIR
_hash_dir   dl   ~/Downloads   XDG_DOWNLOAD_DIR
_hash_dir   tpl  ~/Templates   XDG_TEMPLATES_DIR
_hash_dir   pub  ~/Public      XDG_PUBLICSHARE_DIR
_hash_dir   doc  ~/Documents   XDG_DOCUMENTS_DIR
_hash_dir   m    ~/Music       XDG_MUSIC_DIR
_hash_dir   p    ~/Pictures    XDG_PICTURES_DIR
_hash_dir   v    ~/Movies      XDG_VIDEOS_DIR
#;

#: Other dirs other machines might share
_hash_dir   z     "$ZDOTDIR"
_hash_dir   zs    "$ZDOTDIR"
_hash_dir   l     ~/.local
_hash_dir   local ~/.local
_hash_dir   bin   ${XDG_DATA_HOME}/bin  XDG_BIN_HOME # non-standard, but common
_hash_dir   lua   ${XDG_DATA_HOME}/lua
_hash_dir   awk   ${XDG_DATA_HOME}/awk

#;
if [[ $HOST == "domo" ]]
then
_hash_dir   u    ~/bin
_hash_dir   d    ~/dev
_hash_dir   r    ~/dev/repos
_hash_dir   in   ~/Incomming
_hash_dir   ds   ~/Development
_hash_dir   sb   ~/Sandbox
_hash_dir   cb   ~/Chitbox
_hash_dir   dw   ~/Drawer
fi

#;

#: Custom dirs on fogo
if [[ $HOST == "fogo" ]]
then
	_hash_dir   movies ~/Shows/Movies                  MOVIES_DIR
	_hash_dir   tv     ~/Shows/TV                      TV_DIR
	_hash_dir   onair  ~"/Shows/TV currently airing"   ONAIR_DIR
else
	# There's a good chance these wont be mounted yet,
	# so we won't use the function which checks if they exist.
	export MOVIES_DIR="/Volumes/admin/Shows/Movies"
	export TV_DIR="/Volumes/admin/Shows/TV"
	export ONAIR_DIR="/Volumes/admin/Shows/TV currently airing"
	hash -d movies="$MOVIES_DIR"
	hash -d tv="$TV_DIR"
	hash -d onair="$ONAIR_DIR"
fi
#;



unfunction _hash_dir

#;;;

