#::: Named Directories
#    ====
#
# Set these early, because it affects how dirs are displayed and printed.

# Hashes a dir, and optionally sets a variable to it
# usage:  _hash_dir  hash_name  path_to_directory  [variable_name]
function _hash_dir(){
  if [[ -d $2 ]]; then # don't do anything if the directory doesn't exist
    hash -d $1=$2
    if [[ -n $3 ]]; then # set variable if specified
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
export XDG_DATA_DIRS='/opt/homebrew/share:/usr/local/share:/usr/share'
[[ -d '/etc/xdg' ]] && export XDG_CONFIG_DIRS='/etc/xdg'
#;

#: Other, less-standardized, XDG dirs
_hash_dir   k    ~/Desktop     XDG_DESKTOP_DIR
_hash_dir   y    ~/Downloads   XDG_DOWNLOAD_DIR
_hash_dir   tpl  ~/Templates   XDG_TEMPLATES_DIR # linux standard?
_hash_dir   pub  ~/Public      XDG_PUBLICSHARE_DIR
_hash_dir   doc  ~/Documents   XDG_DOCUMENTS_DIR
_hash_dir   m    ~/Music       XDG_MUSIC_DIR
_hash_dir   p    ~/Pictures    XDG_PICTURES_DIR
_hash_dir   v    ~/Movies      XDG_VIDEOS_DIR
#;

#: Other dirs other machines might share
_hash_dir   z     "$ZDOTDIR"
_hash_dir   local ~/.local
_hash_dir   bin   ${XDG_DATA_HOME}/bin
_hash_dir   lua   ${XDG_DATA_HOME}/lua
_hash_dir   awk   ${XDG_DATA_HOME}/awk
_hash_dir   hs    ${XDG_CONFIG_HOME}/hammerspoon

#;

#: Custom dirs for hobo
_hash_dir   u    ~/bin
_hash_dir   d    ~/dev
_hash_dir   r    ~/dev/repos
_hash_dir   i    ~/Incomming
_hash_dir   od   ~/Cloud/odrive
_hash_dir   db   ~/Cloud/odrive/Dropbox
_hash_dir   tmp  ~/Desktop/…Temp
_hash_dir   ds   ~/Development
_hash_dir   sb   ~/Sandbox
_hash_dir   c    ~/Chitbox
_hash_dir   w    ~/Drawer
_hash_dir   L    ~/Personal/finances/Ledger

#;

#: Some frequently used dirs
_hash_dir   awk  ~/.local/share/awk
#;

#: Custom dirs on fogo
_hash_dir   movies "/Volumes/admin/Shows/Movies"                MOVIES_DIR
_hash_dir   tv     "/Volumes/admin/Shows/TV"                    TV_DIR
_hash_dir   onair  "/Volumes/admin/Shows/TV currently airing"   ONAIR_DIR
#;




#: Shortcuts to current project directories on hobo
#

#;
#;;

unfunction _hash_dir

#;;;

