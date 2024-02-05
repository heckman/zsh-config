#::: Integrations
#    ============
#:: Utilites
#   --------
#: info

if (( $+commands[info] )); then
	# no need to set INFOPATH as it is auto-generated from PATH
	alias infopaths="info --debug=2 --output=/dev/null |& awk -F'info: adding | to INFOPATH' 'NF==3{print \$2}'"
fi

#;
#: gawk

if (( $+commands[gawk] )); then
	# export -T creates a "tied" pair
	# export -U makes sure it's unique?
	export -UT AWKPATH awkpath
	awkpath=(
		.
		~/.local/share/awk(N)
		/opt/homebrew/share/awk(N)
		/usr/local/share/awk(N)
		/usr/share/awk(N)
	)
	alias awkpaths='echo ${(F)awkpath}'
fi

#;
#: ffzf

if (( $+commands[fzf] )) && [[ $- == *i* ]]; then
	source "/opt/homebrew/opt/fzf/shell/completion.zsh" 2> /dev/null
	source "/opt/homebrew/opt/fzf/shell/key-bindings.zsh"
fi

#;
#: direnv
eval "$(direnv hook zsh)"
#;
#;;
#:: Applications
#   ------------
#: joplin

function jp(){
	local token="$JOPLIN_API_TOKEN"
	local port=41184
	local delim
	if grep -q '\?' <<< "$1"; then delim='&'; else delim='?'; fi
	curl -s "http://localhost:${port}/$1${delim}token=${token}"
}

#;
#: iterm2

test -e "${ZDOTDIR}/.iterm2_shell_integration.zsh" && source "${ZDOTDIR}/.iterm2_shell_integration.zsh"

#;
#;;
#:: Programming Languages
#   ---------------------
#: cargo

[[ -s ~/.cargo/env ]] && source ~/.cargo/env # about 2ms

#;
#: ruby

# additions to PATH are in $ZDOTDIR/includes/02-paths.zsh

# For compilers to find ruby
export LDFLAGS="-L/opt/homebrew/opt/ruby/lib"
export CPPFLAGS="-I/opt/homebrew/opt/ruby/include"

# For pkg-config to find ruby
export PKG_CONFIG_PATH="/opt/homebrew/opt/ruby/lib/pkgconfig"

#;
#: chruby

# Ruby environment tool
source /opt/homebrew/opt/chruby/share/chruby/chruby.sh
# To enable auto-switching of Rubies specified by .ruby-version files
source /opt/homebrew/opt/chruby/share/chruby/auto.sh

#;
#: java & scala

#coursier install directory
export PATH="$PATH:/Users/erik/Library/Application Support/Coursier/bin"

# coursier-installed JVM
# export JAVA_HOME="/Users/erik/Library/Caches/Coursier/arc/https/github.com/AdoptOpenJDK/openjdk8-binaries/releases/download/jdk8u292-b10/OpenJDK8U-jdk_x64_mac_hotspot_8u292b10.tar.gz/jdk8u292-b10/Contents/Home"

# homebrew-installed JVM
export JAVA_HOME="/opt/homebrew/Cellar/openjdk/18.0.1/libexec/openjdk.jdk/Contents/Home"

#;
#: golang

export GOPATH=$HOME/.golang
export GOROOT=/opt/homebrew/bin/
export PATH=$PATH:$GOPATH/bin

#;
#;;
#;;;


