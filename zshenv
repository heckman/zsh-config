#!/bin/zsh
# Not executable--shebang is for the editors
# Adapted from <https://github.com/marlonrichert/zsh-launchpad/blob/main/.zshenv>

# This file is sourced often, so we'll keep it short.

# All of our config is in the XDG config directory,
# including this file, which has a symlink in the home root.
ZDOTDIR=${XDG_CONFIG_HOME:=$HOME/.config}/zsh

# Prevent /etc/zshrc_Apple_Terminal from running some unnecessary code.
export SHELL_SESSIONS_DISABLE=1
