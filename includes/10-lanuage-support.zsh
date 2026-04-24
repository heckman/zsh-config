#::: Programming Language Support


#:: Programming Languages
#   ---------------------

#: python
# previously used the default: ~/.python_history
export PYTHON_HISTORY="$XDG_STATE_HOME"/python_history
#;

#: lua
# first look in personal data directory for lua modules,
# then the default locations
export LUA_PATH="${XDG_DATA_HOME}/lua/?.lua;${XDG_DATA_HOME}/lua/?/init.lua;;"
#;


#: pipx
export PIPX_HOME="$XDG_DATA_HOME"/pipx
#;
#: node
export NODE_REPL_HISTORY="$XDG_STATE_HOME"/node_repl_history
#;
#: npm
# there are no files at these paths at the moment, hopefully that is OK
export NPM_CONFIG_INIT_MODULE="$XDG_CONFIG_HOME"/npm/npm-init.js
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME"/npm/npmrc
# previously used the default: ~/.npm
# moved the entire directory here, hopefully it's all cache
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME"/npm
#;

#: bun
path=( $path ~/.bun/bin(N) ) # javascript runtime
#;


#: awk
export AWK_HOME="$XDG_DATA_HOME/awk"
path=( "$AWK_HOME/bin"(N) $path )
# echo "$AWK_HOME/bin"
# echo "${(F)${(s|:|)PATH}}"

# export -T creates a "tied" pair
# export -U makes sure it's unique?
export -UT AWKPATH awkpath
awkpath=(
	.
	$AWK_HOME(N)
	/opt/local/share/awk(N)
	/opt/homebrew/share/awk(N)
	/usr/local/share/awk(N)
	/usr/share/awk(N)
)
alias awkpaths='echo ${(F)awkpath}'

export -UT AWKLIBPATH awklibpath
awklibpath=(
	/opt/local/lib/gawk(N)
	/opt/homebrew/lib/awk(N)
	/usr/local/share/awk(N)
	/usr/share/awk(N)
)
alias awklibpaths='echo ${(F)awklibpath}'

#;

#: pnpm
alias pn=pnpm
path=( $path "$HOME/dev/.pnpm-bin"(N) )
#;
#: perl
export PERL_CPANM_HOME="$XDG_CACHE_HOME"/cpanm
#;
#: cargo
export CARGO_HOME="$XDG_DATA_HOME"/cargo
[[ -s "$CARGO_HOME/env" ]] && source "$CARGO_HOME/env" # about 2ms
path=( $path $CARGO_HOME/bin(N) )

#;
#: ruby

# additions to PATH are in $ZDOTDIR/includes/02-paths.zsh

# previously used the default: ~/.gem
export GEM_HOME="$XDG_DATA_HOME"/gem
# previously used the default: ~/.gem/spec
export GEM_SPEC_CACHE="$XDG_CACHE_HOME"/gem

# uncomment LDFLAGS, CPPFLAGS, and PKG_CONFIG_PATH
# later if they seem necessary

# For compilers to find ruby
# export LDFLAGS="-L/opt/homebrew/opt/ruby/lib"
# export CPPFLAGS="-I/opt/homebrew/opt/ruby/include"

# For pkg-config to find ruby
# export PKG_CONFIG_PATH="/opt/homebrew/opt/ruby/lib/pkgconfig"

## solargraph
export SOLARGRAPH_CACHE="$XDG_CACHE_HOME"/solargraph

## bundler
# moved existing ~/.bundle/cache to here:
export BUNDLE_USER_CACHE="$XDG_CACHE_HOME"/bundle
export BUNDLE_USER_CONFIG="$XDG_CONFIG_HOME"/bundle
export BUNDLE_USER_PLUGIN="$XDG_DATA_HOME"/bundle

#;
#: chruby
if [[ -v HOMEBREW_PREFIX ]]
then
# Ruby environment tool
source $HOMEBREW_PREFIX/opt/chruby/share/chruby/chruby.sh
# To enable auto-switching of Rubies specified by .ruby-version files
source $HOMEBREW_PREFIX/opt/chruby/share/chruby/auto.sh
fi

#;
#: java & scala

#coursier install directory
path=( $path "$HOME/Library/Application Support/Coursier/bin"(N) )

# coursier-installed JVM
# export JAVA_HOME="/Users/erik/Library/Caches/Coursier/arc/https/github.com/AdoptOpenJDK/openjdk8-binaries/releases/download/jdk8u292-b10/OpenJDK8U-jdk_x64_mac_hotspot_8u292b10.tar.gz/jdk8u292-b10/Contents/Home"

# homebrew-installed JVM
[[ -v HOMEBREW_PREFIX ]] &&
	export JAVA_HOME="$HOMEBREW_PREFIX/Cellar/openjdk/18.0.1/libexec/openjdk.jdk/Contents/Home"

#;
#: golang

export GOPATH="$XDG_DATA_HOME"/go
# export GOROOT=/opt/homebrew/bin/
[[ -v HOMEBREW_PREFIX ]] &&
	export GOROOT="$HOMEBREW_PREFIX/opt/go/libexec"
path=( $path "$GOPATH/bin"(N) )


#;
#: scala

# scala build tool
alias sbt="sbt -ivy \"$XDG_DATA_HOME/ivy2\" -sbt-dir \"$XDG_DATA_HOME/sbt\""
#;


#;;
#;;;



