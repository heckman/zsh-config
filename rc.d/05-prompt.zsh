#!/bin/zsh

##
# Prompt theme
#

# Reduce startup time by making the left side of the primary prompt visible
# *immediately.*

# This function encountes unset variables:
# .znap.prompt:42: : parameter not set
setopt  unset
znap prompt launchpad
setopt NO_unset

# `znap prompt` can autoload our prompt function, because in 04-env.zsh, we
# added its parent dir to our $fpath.
