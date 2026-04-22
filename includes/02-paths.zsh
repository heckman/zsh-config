#::: Paths


#: path
export -U PATH path # -U for unique (must we do it for both of a tied pair?)
path=( # (N): null if file doesn't exist
  ~/bin(N)            # my personal utilities
  ~/.local/bin(N)     # locally installed binaries
  /usr/local/bin(N)   # homebrew uses this
  /usr/local/sbin(N)  # homebrew uses this
  $path
)
alias paths='echo "${(F)path}"'
#;




# [ -z "${MANPATH-}" ] || export MANPATH=":${MANPATH#:}";
# export INFOPATH="/usr/local/share/info:${INFOPATH:-}";


#: fpath
export -U FPATH fpath
fpath=(
  $ZDOTDIR/completions(N)
  $ZDOTDIR/functions(N)
  ~/.local/share/zsh/site-functions(N)
  $fpath
)
alias fpaths='echo ${(F)fpath}'
#;


#: manpath
# the man path is auto-generated from the path
alias manpaths='manpath | tr ":" "\n"' #echo ${(F)manpath}
#;


#;;;
