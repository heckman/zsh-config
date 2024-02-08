# adapted from
# https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/.zshrc
# most of the included files were based on examples in this repository
# so is this:

() {
  # set variables here that will be used by the included scripts
  # local foo_path=~/.config/foo
  local file=
  for file in $ZDOTDIR/includes/<->*-*.zsh(n); do # <-> matches any number
    # echo $file
    source $file
  done
} "$@"

