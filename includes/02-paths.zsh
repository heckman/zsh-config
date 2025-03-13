#::: Paths

# -U ensures each entry in these is Unique (that is, discards duplicates).
# I don't understand why we need to do this to both of a "tied" pair.

export -U PATH path # -U for unique (must we do it for both of a tied pair?)
path=( # (N): null if file doesn't exist
  ~/bin(N) # my personal utilities
  ~/.local/bin(N) # locally installed binaries
  ~/.cargo/bin(N) # rust binaries
  ~/.bun/bin(N) # javascript runtime
  /opt/homebrew/bin(N)
  /opt/homebrew/sbin(N)
  /opt/homebrew/opt/openjdk/bin(N) # java
  /opt/homebrew/opt/ruby/bin(N)
  /opt/homebrew/lib/ruby/gems/3.2.0/bin(N)
  /opt/homebrew/lib/ruby/gems/3.1.0/bin(N)
  $path
)
alias paths='echo ${(F)path}'

export -U FPATH fpath
fpath=(
  $ZDOTDIR/completions
  $ZDOTDIR/functions
  $fpath
  ~/.local/share/zsh/site-functions(N)
)
alias fpaths='echo ${(F)fpath}'

#: man
# the man path is auto-generated from the path
alias manpaths='manpath | tr ":" "\n"' #echo ${(F)manpath}
#;

#: osascript

export OSA_LIBRARY_PATH=~/.local/share/osa-library


#;;;
