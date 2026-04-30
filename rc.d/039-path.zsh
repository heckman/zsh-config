

(){
	typeset B=$HOMEBREW_PREFIX # for breveity

	#:::: PERSONAL LOCATIONS

	typeset -a p=(
		~/bin(/N) # my personal scripts
		~/.local/bin(/N)
	)

	#;:

	#:::: INDEPENDENT LOCATIONS

	#: gawk
	export AWK_HOME=${XDG_DATA_HOME:-~/.local/share}/awk
	export -UT AWKPATH awkpath
	awkpath=(
		.
		$AWK_HOME(/N)
		/opt/local/share/awk(/N)
		${B+$B/share/awk}(/N)
		/usr/local/share/awk(/N)
		/usr/share/awk(/N)
	)
	alias awkpaths='echo ${(F)awkpath}'
	##
	export -UT AWKLIBPATH awklibpath
	awklibpath=(
		/opt/local/lib/gawk(/N)
		${B+$B/lib/awk}(/N)
		/usr/local/share/awk(/N)
		/usr/share/awk(/N)
	)
	alias awklibpaths='echo ${(F)awklibpath}'
	#;

	#: cargo
	z4h source -- ${CARGO_HOME:-$HOME/.cargo}/env
	p+=( ${CARGO_HOME:-$HOME/.cargo}/bin(/N) )
	#;

	#: golang
	# move to a place consistent with .npm and .cargo
	p+=( ${GOPATH:=$HOME/.go}/bin(/N) )
	export GOPATH
	#;

	#: lua
	# prepend personal packages to the default locations
	export LUA_PATH="${XDG_DATA_HOME}/lua/?.lua;${XDG_DATA_HOME}/lua/?/init.lua;;"
	#;

	#: bun
	p+=( ~/.bun/bin(/N) )
	#;

	#: pnpm
	alias pn=pnpm
	p+=( ~/dev/.pnpm-bin(/N) )
	#;

	#: ruby
	p+=(
		${B:+$B/opt/ruby/bin}(/N)
		${B:+$B/lib/ruby/gems/3.2.0/bin}(/N)
		${B:+$B/lib/ruby/gems/3.1.0/bin}(/N)
	)
	#;

	#: chruby
	z4h source -- ${B:+$B/opt/chruby/share/chruby/chruby.sh}
	z4h source -- ${B:+$B/opt/chruby/share/chruby/auto.sh}
	#;

	#: java
	export JAVA_HOME=$(/usr/libexec/java_home)
	p+=( ${B:+$B/opt/openjdk/bin(/N)} )
	#;

	#: coursier
	p+=( "$HOME/Library/Application Support/Coursier/bin"(/N) )
	#;

	#;:

	#:::: COMBINED PATHS

	##
	## add bin directories to path
	#: path
	path=(
		$p

		/usr/local/bin(/N)  # homebrew (intel) & manually installed
		/usr/local/sbin(/N) # homebrew (intel) & manually installed
		## z4h adds paths to homebrew and macport bin/sbin dirs
		## if we abandon it, we'll need to add these:
		# /opt/homebrew/bin(/N) # homebrew (apple silicon)
		# /opt/homebrew/sbin(/N) # homebrew (apple silicon)
		# /opt/local/bin(/N) # macports
		# /opt/local/sbin(/N) # macports

		$path
	)
	alias paths='echo ${(F)path}'
	#;

	#: fpath
	# export -U FPATH fpath
	# fpath definition hase been moved to preceed z4h init,
	# so that the completions are availalbe for compinit
	alias fpaths='echo ${(F)fpath}'
	#;

	#: manpath
	# no need to set MANPATH as it is auto-generated from PATH
	alias manpaths='manpath | tr ":" "\n"' #echo ${(F)manpath}
	#;

	#: infopath
	# no need to set INFOPATH as it is auto-generated from PATH
	if (( $+commands[info] ))
	then
		alias infopaths="info --debug=2 --output=/dev/null |& awk -F'info: adding | to INFOPATH' 'NF==3{print \$2}'"
	fi
	#;

	#;:

}
