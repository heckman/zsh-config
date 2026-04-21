# # Autocomplete modifications and keybindings

# Reassign keys You can use Zsh's bindkey command, after loading
# Autocomplete, to customize your keybindings. Below are some examples
# of what you can do with this.


# ## Make Tab and Shift-Tab cycle completions on the command line
#
# This makes Tab and Shift-Tab, when pressed on the command line, cycle
# through listed completions, without changing what's listed in the
# menu:

# ```
# bindkey              '^I'         menu-complete
# bindkey "$terminfo[kcbt]" reverse-menu-complete
# ```


# ## Make Tab and Shift-Tab go to the menu
#
# This makes Tab and Shift-Tab, when pressed on the command line, enter
# the menu instead of inserting a completion:

# ```
# bindkey              '^I' menu-select
# bindkey "$terminfo[kcbt]" menu-select
# ```


# ## Make Tab and Shift-Tab change the selection in the menu
#
# This makes Tab and Shift-Tab move the selection in the menu right and
# left, respectively, instead of exiting the menu:

# ```
# bindkey -M menuselect              '^I'         menu-complete
# bindkey -M menuselect "$terminfo[kcbt]" reverse-menu-complete
# ```


# ## Make `←` and `→` always move the cursor on the command line
#
# This makes `←` and `→` always move the cursor on the command line,
# even when you are in the menu:

# ```
bindkey -M menuselect  '^[[D' .backward-char  '^[OD' .backward-char
bindkey -M menuselect  '^[[C'  .forward-char  '^[OC'  .forward-char
# ```


# ## Make Enter always submit the command line
#
# This makes Enter always submit the command line, even when you are in
# the menu:

# ```
bindkey -M menuselect '^M' .accept-line
# ```


# ## Restore Zsh-default history shortcuts
#
# This restores the default Zsh keybindings for history control:

# ```
bindkey -M emacs \
    "^[p"   .history-search-backward \
    "^[n"   .history-search-forward \
    "^P"    .up-line-or-history \
    "^[OA"  .up-line-or-history \
    "^[[A"  .up-line-or-history \
    "^N"    .down-line-or-history \
    "^[OB"  .down-line-or-history \
    "^[[B"  .down-line-or-history \
    "^R"    .history-incremental-search-backward \
    "^S"    .history-incremental-search-forward \
    #
bindkey -a \
    "^P"    .up-history \
    "^N"    .down-history \
    "k"     .up-line-or-history \
    "^[OA"  .up-line-or-history \
    "^[[A"  .up-line-or-history \
    "j"     .down-line-or-history \
    "^[OB"  .down-line-or-history \
    "^[[B"  .down-line-or-history \
    "/"     .vi-history-search-backward \
    "?"     .vi-history-search-forward \
    #
# ```


# ## Pass arguments to compinit
#
# If necessary, you can let Autocomplete pass arguments to
# compinit as follows:

# ```
zstyle '*:compinit' arguments -D -i -u -C -w
# ```


# ## First insert the common substring
#
# You can make any completion widget first insert the longest
# sequence of characters that will complete to all completions
# shown, if any, before inserting actual completions:

# ```
# # All Tab widgets
# zstyle ':autocomplete:*complete*:*' insert-unambiguous yes
#
# # All history widgets
# zstyle ':autocomplete:*history*:*' insert-unambiguous yes
#
# #^S
# zstyle ':autocomplete:menu-search:*' insert-unambiguous yes
# ```


# ## Insert prefix instead of substring
#
# When using the above, if you want each widget to first try to
# insert only the longest prefix that will complete to all
# completions shown, if any, then add the following:

# ```
zstyle ':completion:*:*' matcher-list 'm:{[:lower:]-}={[:upper:]_}' '+r:|[.]=**'
# ```

# Note, though, that this will also slightly change what
# completions are listed initially. This is a limitation of the
# underlying implementation in Zsh.


# ## Customize common substring message
#
# You can customize the way the common substring is presented. The
# following sets the presentation to the default:

# ```
builtin zstyle ':autocomplete:*:unambiguous' format \
    $'%{\e[0;2m%}%Bcommon substring:%b %0F%11K%d%f%k'
# ```

# `%d` will be replaced with the common substring. Additionally,
# the following Zsh prompt escape sequences are supported for
# adding visual effects:
#
# - `%B`: bold
# - `%F`: foreground color
# - `%K`: background color
# - `%S`: terminfo "standout"
# - `%U`: underline
# - `%{...%}`: arbitrary ANSI escape sequence


# ## Make Enter submit the command line straight from the menu
#
# By default, pressing Enter in the menu search exits the search
# and pressing it otherwise in the menu exits the menu. If you
# instead want to make Enter always submit the command line, use
# the following:

# ```
bindkey -M menuselect '\r' .accept-line
# ```


# ## Add or don't add a space after certain completions
#
# When inserting a completion, a space is added after certain
# types of completions. The default list is as follows:

# ```
zstyle ':autocomplete:*' add-space \
    executables aliases functions builtins reserved-words commands
# ```

# Modifying this list will change when a space is inserted. If you
# change the list to `*`, a space is always inserted. If you put
# no elements in the list, then a space is never inserted.


# ## Don't add a semicolon after history completions
#
# By default, Autocomplete adds a semicolon to each history line
# to allow adding another line with CtrlSpace. You can deactivate
# this feature as follows:

# ```
zstyle ':autocomplete:*' add-semicolon no
# ```


# ## Start each command line in history search mode
#
# This will make Autocomplete behave as if you pressed CtrlR at
# the start of each new command line:

# ```
zstyle ':autocomplete:*' default-context history-incremental-search-backward
# ```


# ## Wait with autocompletion until typing stops for a certain amount of seconds
#
# Normally, Autocomplete fetches completions after you stop typing
# for about 0.05 seconds. You can change this as follows:

# ```
zstyle ':autocomplete:*' delay 0.1  # seconds (float)
# ```


# ## Wait longer before timing out autocompletion
#
# Slow autocompletion can make the command line hang. Therefore,
# by default, Autocomplete waits at most 1 second for completion
# to finish. You can change this value as follows:

# ```
zstyle ':autocomplete:*' timeout 2.0  # seconds (float)
# ```

# Note, though, that increasing this value can make your command
# line feel less responsive.


# ## Wait for a minimum amount of input
#
# To suppress autocompletion until a minimum number of characters
# have been typed:

# ```
zstyle ':autocomplete:*' min-input 3
# ```


# ## Don't show completions if the current word matches a pattern
#
# For example, this will stop completions from showing whenever
# the current word consists of two or more dots:

# ```
zstyle ':autocomplete:*' ignored-input '..##'
# ```


# ## Change the max number of lines shown
#
# By default, Autocomplete lets the history menu fill half of the
# screen, and limits all real-time listings to a maximum of 16
# lines. You can change these limits as follows:
#
# Note: `-e` lets you specify a dynamically generated value.

# ```
# Override default for all listings
# $LINES is the number of lines that fit on screen.
zstyle -e ':autocomplete:*:*' list-lines 'reply=( $(( LINES / 3 )) )'

# Override for recent path search only
zstyle ':autocomplete:recent-paths:*' list-lines 10

# Override for history search only
zstyle ':autocomplete:history-incremental-search-backward:*' list-lines 8

# Override for history menu only
zstyle ':autocomplete:history-search-backward:*' list-lines 2000
# ```

# Note that for all real-time listings, the maximum number of
# lines is additionally capped to the number of lines that fit on
# screen. However, there is no such limit for the history menu. If
# that generates more lines than fit on screen, you can simply use
# PgUp and PgDn to scroll through the excess lines. (Note: On some
# terminals, you have to additionally hold Shift or, otherwise, it
# will scroll the terminal buffer instead.)


# ## Use a custom backend for recent directories/files
#
# Autocomplete by default uses cdr to keeping track of and list
# recent directories (but not files). Override the following two
# functions to supply Autocomplete with recent directories/files
# from any source that you like:

# ```
# This function should populate an array $reply with a list of
# absolute paths. Path completions are listed in the same order as
# in this array.
chpwd_recent_filehandler() {
  reply=( '/first/recent/dir' '/recent/file' '/second/recent/dir' )
}

# Called whenever you change dirs, to give you a chance to write
# the new dir to file. NOTE: If you override the function above,
# then you are *required* to override this one, too. Can be left
# empty, though.
chpwd_recent_dirs() {}
# ```


# ## Auto-include recent directories
#
# Instead of having to press a keyboard shortcut, you can
# automatically include recent directories whenever directories
# are listed:

# ```
# Show recent dirs unless the current word is empty or equal to an existing directory.
zstyle -e ':completion:*:directories' fake '
    [[ -z $PREFIX$SUFFIX || -d $PREFIX$SUFFIX ]] ||
        +autocomplete:recent-directories
'
zstyle ':completion:*:directories' sort no
# ```

