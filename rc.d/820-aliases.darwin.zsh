#: aliases to custom functions

alias m='x-man'
alias id='bundle-id'
alias hide='hide-file'
alias unhide='unhide-file'

alias unquarantine='sudo xattr -rd com.apple.quarantine'

alias alias-target=readalias
alias Alias='is-alias' # for use as glob qualifier: *(+Alias)

#;

#: system information
# display the items that can run in the backgound
# filtered by developer
alias background-developer='sudo sfltool dumpbtm | awk '"'"'/^ *Name/{printf substr($0,23)}/^ *Developer Name/{print " (",substr($0,24),")"}'"'"' | sort -u GI'
#;

#: JXA -javascript-for-automation
alias jaxi='echo "COPY/PASTE:"; echo "ObjC.import(\"stdlib\")"; echo "var app = Application.currentApplication();app.includeStandardAdditions = true"; /usr/bin/osascript -il JavaScript'
alias jxa='/usr/bin/osascript -ss -l JavaScript'
#;


alias plb=/usr/libexec/PlistBuddy

# because I often type it incorrectly
alias dnsflush="dns-flush"
alias flush-dns="dns-flush"
alias flushdns="dns-flush"

(( $+commands[fileicon] )) && {
	alias get-icon='fileicon get'
	alias unset-icon='fileicon rm'
}

# change directory to the directory of the first selected item
# or to the first selected item itself, if it is a directory
# (this relies on the fact that pfs will print directories with a trailing / )
alias cds='cd ${"$(pfs|head -1)"%/*}'

# change directory to the directory of the target of the specified
# alias or to the alias target itself, if it is a directory
alias cda='(){ local dir; dir=$(readalias $1) && { cd $dir 2>/dev/null || cd $dir:h }}'


alias remove-metadata='/usr/bin/xattr -c'

# from ohmyzsh/plugins/macos/macos.plugin.zsh,
# from which it is extracted elsewhere
#
# alias hidefiles='defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder'
# alias showfiles='defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder'
#


#::: Applications
#    ============
#: Browsers
alias chrome='"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"'
alias firefox='/Applications/Firefox.app/Contents/MacOS/firefox'

#;
#: Editors
alias    typora='open -a Typora'
alias        tp='open -a Typora'
alias panwriter='open -a PanWriter'
alias        pw='open -a PanWriter'
alias        tm='/opt/homebrew/bin/mate'
#;
