#::: Programming Language Support


#:: Programming Languages
#   ---------------------

#: python
# previously used the default: ~/.python_history
export PYTHON_HISTORY="$XDG_STATE_HOME"/python_history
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
#: pnpm
alias pn=pnpm
export PATH="$PATH:$HOME/dev/.pnpm-bin"
#;
#: perl
export PERL_CPANM_HOME="$XDG_CACHE_HOME"/cpanm
#;
#: cargo
export CARGO_HOME="$XDG_DATA_HOME"/cargo
[[ -s "$CARGO_HOME/env" ]] && source "$CARGO_HOME/env" # about 2ms
export "PATH=$PATH:$CARGO_HOME/bin"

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

export GOPATH="$XDG_DATA_HOME"/go
# export GOROOT=/opt/homebrew/bin/
export GOROOT=$(brew --prefix go)/libexec
export PATH=$PATH:$GOPATH/bin

#;
#: scala

# scala build tool
alias sbt="sbt -ivy \"$XDG_DATA_HOME/ivy2\" -sbt-dir \"$XDG_DATA_HOME/sbt\""
#;


#;;
#;;;

