# ~/.zshenv should only be a one-liner that sources this file
# echo ". ~/.config/zsh/.zshenv" >| ~/.zshenv


# make sure XDG dirs are always set
export XDG_CONFIG_HOME=~/.config
export XDG_CACHE_HOME=~/.cache
export XDG_DATA_HOME=~/.local/share
export XDG_RUNTIME_DIR=~/.run

if [[ "$OSTYPE" == darwin* ]]; then
  export XDG_DESKTOP_DIR="$HOME/Desktop"
  export XDG_DOWNLOAD_DIR="$HOME/Downloads"
  # export XDG_TEMPLATES_DIR="$HOME/..."
  export XDG_PUBLICSHARE_DIR="$HOME/Public"
  export XDG_DOCUMENTS_DIR="$HOME/Documents"
  export XDG_MUSIC_DIR="$HOME/Music"
  export XDG_PICTURES_DIR="$HOME/Pictures"
  export XDG_VIDEOS_DIR="$HOME/Videos"
fi

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

. "$HOME/.cargo/env"
