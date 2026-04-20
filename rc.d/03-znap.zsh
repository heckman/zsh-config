#!/bin/zsh
# Not executable--shebang is for the editors
# adapted from https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/rc.d/03-zsnap.zsh

###
### Plugin manager

export REPOS=$HOME/Repos
local znap_repo_dir=${REPOS:-$HOME/Repos}/marlonrichert
local znap=$znap_repo_dir/zsh-snap/znap.zsh

# Auto-install Znap if it's not there yet.
if ! [[ -r $znap ]]
then   # Check if the file exists and can be read.
	mkdir -p $znap_repo_dir
	git -C $znap_repo_dir clone --depth 1 -- https://github.com/marlonrichert/zsh-snap.git
fi

. $znap   # Load Znap.
