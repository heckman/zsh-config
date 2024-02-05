#::: DIRS
#    ====
#  adapted from
#  https://github.com/marlonrichert/zsh-launchpad/.config/zsh/rc.d/02-dirs.zsh
#
#:: Named Dirs
#   ----------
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
#: XDG dirs
# Explicit definitions allow them to be used elsewhere
# (They also remind me what the standards are)
_hash_dir   data    ~/.local/share  XDG_DATA_HOME
_hash_dir   config  ~/.config       XDG_CONFIG_HOME
_hash_dir   state   ~/.local/state  XDG_STATE_HOME
_hash_dir   cache   ~/.cache        XDG_CACHE_HOME
_hash_dir   run     ~/.run          XDG_RUNTIME_DIR  # not a default?
export XDG_DATA_DIRS='/usr/local/share/:/usr/share/'
[[ -d '/etc/xdg' ]] && export XDG_CONFIG_DIRS='/etc/xdg'
#;
#: Other, less-standardized, XDG dirs
_hash_dir   d    ~/Desktop     XDG_DESKTOP_DIR
_hash_dir   y    ~/Downloads   XDG_DOWNLOAD_DIR
_hash_dir   tpl  ~/Templates   XDG_TEMPLATES_DIR # linux standard?
_hash_dir   pub  ~/Public      XDG_PUBLICSHARE_DIR
_hash_dir   doc  ~/Documents   XDG_DOCUMENTS_DIR
_hash_dir   m    ~/Music       XDG_MUSIC_DIR
_hash_dir   p    ~/Pictures    XDG_PICTURES_DIR
_hash_dir   v    ~/Videos      XDG_VIDEOS_DIR
#;
#: Other standardish dirs
_hash_dir   z    "$ZDOTDIR"
_hash_dir   bin  ~/.local/bin
#;
#: Custom dirs for hobo
_hash_dir   u    ~/u
_hash_dir   i    ~/Incomming
_hash_dir   od   ~/Cloud/odrive
_hash_dir   db   ~/Cloud/odrive/Dropbox
_hash_dir   tmp  ~/Desktop/…Temp
_hash_dir   dev  ~/Development
_hash_dir   sbx  ~/Sandbox
_hash_dir   dwr  ~/Drawer
#;
#: Project directories on hobo
_hash_dir   linda-lmft  "/Users/erik/Personal/linda/private practice/linda's website/linda-lmft.com"
#;
unfunction _hash_dir
#;;
#:: Navigation
#   ----------
# To be safe, use autocd only with paths starting with ~  .. or /
setopt AUTO_CD

alias '..'='cd ..'
alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias .1='cd ..'
alias .2='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'

alias ,='cd ~; cd -P'
alias ~='cd ~'
alias -- -='cd -'
alias 1='cd -'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'

# TODO : function does not belong in this file
function mkcd() { mkdir "$1" && cd "$1"; }
#;;
# TODO : PWD COPY does not belong in this file
#: PWD COPY
alias pc='pwd | pbcopy'
#;
#;;;

