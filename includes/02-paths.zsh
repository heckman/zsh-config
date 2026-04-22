#::: Paths

# -U ensures each entry in these is Unique (that is, discards duplicates).
# I don't understand why we need to do this to both of a "tied" pair.

export -U PATH path # -U for unique (must we do it for both of a tied pair?)
path=( # (N): null if file doesn't exist
  /opt/homebrew/bin(N)
  /opt/homebrew/sbin(N)
  /opt/homebrew/opt/openjdk/bin(N) # java
  /opt/homebrew/opt/ruby/bin(N)
  /opt/homebrew/lib/ruby/gems/3.4.0/bin(N)
  /opt/homebrew/lib/ruby/gems/3.2.0/bin(N)
  /opt/homebrew/lib/ruby/gems/3.1.0/bin(N)
  /opt/local/bin(N) # macports
  /opt/local/sbin(N) # macports
  /usr/local/bin(N) # homebrew on intel mac
  /usr/local/sbin(N) # homebrew on intel mac
  $path
)
alias paths='echo ${(F)path}'

export -U FPATH fpath
fpath=(
  $ZDOTDIR/completions
  $ZDOTDIR/functions
  ~/.local/share/zsh/site-functions(N)
  $fpath
)
alias fpaths='echo ${(F)fpath}'

#: manpath
# no need to set MANPATH as it is auto-generated from PATH
alias manpaths='manpath | tr ":" "\n"' #echo ${(F)manpath}
#;

#: infopath
if (( $+commands[info] )); then
	# no need to set INFOPATH as it is auto-generated from PATH
	alias infopaths="info --debug=2 --output=/dev/null |& awk -F'info: adding | to INFOPATH' 'NF==3{print \$2}'"
fi


#: osascript
#@ the following path was moved, confirm nothing uses it before deleting
# export OSA_LIBRARY_PATH=~/.local/share/osa-library
#;

#;;;
