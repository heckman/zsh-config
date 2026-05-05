#### MacOS
#
# addional macos tools
#
# (additional to the oh my zsh macos plugin)
#! slowly moving these to autoloaded functions, or the aliases.darwin.zsh file

# display the items that can run in the backgound
# filtered by developer
alias background-developer='sudo sfltool dumpbtm | awk '"'"'/^ *Name/{printf substr($0,23)}/^ *Developer Name/{print " (",substr($0,24),")"}'"'"' | sort -u GI'


#……… Visibility

#¬¬
#……… MacOS Alias files
# function is-alias () { # test if a file is an alias
# 	test 1 -eq "$(GetFileInfo -aa "$1")"
# }
# function alias-target () { # print the target file of the alias, can be used like "isAlias"
#     osascript 2> /dev/null  <<EOS
# tell application "Finder" to get posix path of (original item of ((POSIX file "$1") as alias) as alias)
# EOS
# }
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



#: move to executable script

# wrappers for fileicon
# requires fileicon (brew install fileicon)
set-icon(){ local target="$1" icon="$2"
  local icon_dir="$XDG_DATA_HOME/icons"
  local message
  if [[ -z "$target" ]]
  then
    echo "Usage: set-icon <target> [icon]" >&2
    return 1
  fi
  if [[ ! -e "$target" ]]
  then
    echo "Target '$target' not found." >&2
    return 1
  fi
  if [[ -n "$icon" ]]
  then
    if [[ -f "$icon" ]]
    then
      message="Applying file '$(basename "${icon%.*}")' as icon for '${target}'"
    else
      icon="$(
        fd -1 "^$2\.icns$" "$icon_dir" | grep . ||
        fd -1 "^$2\." "$icon_dir" | grep . ||
        fd -1 "^$2" "$icon_dir" | grep . ||
        fd -1 "$2" "$icon_dir" | grep . ||
        fd --follow -1 "^$2\.icns$" "$icon_dir" | grep . ||
        fd --follow -1 "^$2\." "$icon_dir" | grep . ||
        fd --follow -1 "^$2" "$icon_dir" | grep . ||
        fd --follow -1 "$2" "$icon_dir" | grep .
      )" || {
        echo "No icon found in '$icon_dir' for '$2'" >&2
        return 1
      }
      message="Applying '$(basename "${icon%.*}")' icon to '${target}'"
      if is-alias "$icon"
      then
        icon="$(alias-target "$icon")"
        if [[ -z "$icon" ]]
        then
          echo "Alias target for '$icon' not found." >&2
          return 1
        fi
      fi
    fi
  else
    icon="$target"
    message="No icon specified, using contents of '$target' for its own icon"
  fi
  if [[ -f "$icon" ]]
  then
    printf "%s..." "$message"
    if fileicon --quiet set "$target" "$icon"
    then
      printf '%s\n' "OK"
      return 0
    else
      echo "Failed to set icon for '$target'." >&2
      return 1
    fi
  elif [[ -d "$icon" ]]
  then
    echo "No icon specified." >&2
    return 1
  else
    echo "Icon '$icon' not found." >&2
    return 1
  fi
}
