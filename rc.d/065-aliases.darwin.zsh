#% JXA -javascript-for-automation
alias jaxi='echo "COPY/PASTE:"; echo "ObjC.import(\"stdlib\")"; echo "var app = Application.currentApplication();app.includeStandardAdditions = true"; /usr/bin/osascript -il JavaScript'
#%
alias jxa='/usr/bin/osascript -ss -l JavaScript'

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
alias cds='cd ${"$(pfs|head -1)"%/*}'

# change directory to the directory of the target of the specified
# alias or to the alias target itself, if it is a directory
alias cda='(){cd ${"$(alias-target $1)"%/*}}'


alias remove-metadata='/usr/bin/xattr -c'

# from ohmyzsh/plugins/macos/macos.plugin.zsh
#
alias hidefiles='defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder'
alias showfiles='defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder'
#
# functions from that plugin have been extracted with:
#
# $ZDOTDIR/scripts/extract-functions -f $ZDOTDIR/rc.d/macos.plugin.zsh $ZDOTDIR/functions.darwin/ohmyzsh
