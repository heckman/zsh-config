#::: Programming Language Support


#:: Programming Languages
#   ---------------------
#: cargo

[[ -s ~/.cargo/env ]] && source ~/.cargo/env # about 2ms

#;
#: ruby

# additions to PATH are in $ZDOTDIR/includes/02-paths.zsh

# uncomment LDFLAGS, CPPFLAGS, and PKG_CONFIG_PATH
# later if they seem necessary

# For compilers to find ruby
# export LDFLAGS="-L/opt/homebrew/opt/ruby/lib"
# export CPPFLAGS="-I/opt/homebrew/opt/ruby/include"

# For pkg-config to find ruby
# export PKG_CONFIG_PATH="/opt/homebrew/opt/ruby/lib/pkgconfig"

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
# export GOROOT=/opt/homebrew/bin/
export GOROOT=$(brew --prefix go)/libexec
export PATH=$PATH:$GOPATH/bin

#;
#;;
#;;;


