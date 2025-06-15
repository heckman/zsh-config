#### MacOS
#
# addional macos tools
#
# (additional to the oh my zsh macos plugin)



# display the items that can run in the backgound
# filtered by developer
alias background-developer='sudo sfltool dumpbtm | awk '"'"'/^ *Name/{printf substr($0,23)}/^ *Developer Name/{print " (",substr($0,24),")"}'"'"' | sort -u GI'

#……… Finder
alias ql='quick-look' # function defined in ohmyzsh plugin

#……… Visibility
alias hide="SetFile -P -a V"
alias show="SetFile -P -a v"
alias show-extension="SetFile -a e"
alias hide-extension="SetFile -a E"
#¬¬
#……… MacOS Alias files
function is-alias () { # test if a file is an alias
	test 1 -eq "$(GetFileInfo -aa "$1")"
}
function alias-target () { # print the target file of the alias, can be used like "isAlias"
    osascript 2> /dev/null  <<EOS
tell application "Finder" to get posix path of (original item of ((POSIX file "$1") as alias) as alias)
EOS
}
function alias-name-reset () {
  osascript 2> /dev/null  <<EOS
tell application "Finder"
    set alias_file to alias POSIX file "$1"
    set new_name to name of (original item of alias_file)
    set name of alias_file to new_name
end tell
EOS
}
function alias2symlink () { local a="${1}" t="${2:-$1}" p
  p="$(get-alias "$1")"
  [[ -n "$p" ]] && ln -sfh "$p" "$t"
}

function alias2hardlink () { # doesn't work with folders
  [[ -d $1 ]] && { echo "Can't make a hard link to a directory.">2; exit 1; }
	local ALIAS="$(get-alias "$1")"
  [[ -n "$ALIAS" ]] && ln -f "$ALIAS" "$1"
}
function cda () { # change directory to where the alias is
  ALIAS="$(get-alias "$1")" &&
  cd "$ALIAS"
  # cd "$(alisma -p "$1")"
}

#¬¬
#……… Meta Data
function remove-metadata () { # remove all meta-data from a file
  for attibute in $(xattr "$1"); do
    xattr -d "$attibute" "$1"
  done
}

function dns-flush () { # flush the dns cache
  sudo dscacheutil -flushcache
  sudo killall -HUP mDNSResponder
  say "D N S flushed"
}
alias dnsflush="dns-flush"
alias flush-dns="dns-flush"
alias flushdns="dns-flush"


function cds() {
  local target; target=$(pfs | head -1)
  if [[ -z $target ]]; then
    cdf
  elif [[ -d $target ]]; then
    cd $target
  else
    printf '%s ' ${target##*/} | pbcopy
    cd ${target%/*}
  fi
}

# updated function for Ventura
# from https://github.com/ohmyzsh/ohmyzsh/pull/11324/commits/8e22ea2a8547463c4be0dd8899dbcec6b6268442
function man-preview() {
  local location
  # Don't let Preview.app steal focus if the man page doesn't exist
  location=$(man -w "$@") && mandoc -Tpdf "$location" | open -f -a Preview
}
compdef _man man-preview




function get-app-id(){
  osascript -e "id of app \"${1}\""
}

# why is this a persistent function?
function set-default-browser-for-webloc-files() { local app_name=$1 id=
  # app_name as in chrome or safari or opera etc
  #
  # shellcheck disable=SC2154
  if (( $+commands[duti] )); then
    id=$(get-app-id "$app_name" 2> /dev/null)
    if [[ -n $id ]]; then
      duti -s "$id" com.apple.web-internet-location all
    else
      echo "Can't get application \"$app_name\"". >&2
    fi
  else
    echo "Requires duti (brew install duti)" >&2
    exit 1
  fi
}

set-icon(){ local target="$1" icon="$2"
  if [[ -n "$icon" ]]
  then
    [[ -f "$icon" ]] \
    || icon="$(fd -1 "${2}" "$XDG_DATA_HOME/icons")"
  else
    icon="$target"
  fi
  if [[ -z "${icon:-}" ]]
  then
    echo "'$2' icon not found; available icons:" >&2
    ls "$XDG_DATA_HOME/icons" | sed 's/^\(.*\)\.[^.]*$/  \1/'
  else
    fileicon --quiet set "$target" "$icon" \
    && echo "'$(basename "${icon%.*}")' icon applied to '${target}'"
  fi
}
alias unset-icon='fileicon rm'

