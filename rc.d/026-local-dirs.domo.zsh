###
### Directoris particular to the HOST: domo


typeset -a directories
directories+=(
#       Each entry is an ordered triplet:
#
#	HASH	VARIABLE_NAME		DIRECTORY
#
#       where HASH or VARIABLE_NAME may be - meaning none.
#       If both are -, the entry is ignored.
	u	-	~/bin
	dv	-	~/dev
	rp	REPOS	~/dev/repos
	tmp	-	~/dev/temp
	in	-	~/Incomming
	ds	-	~/Development
	sb	-	~/Sandbox
	cb	-	~/Chitbox
	dw	-	~/Drawer
	lua	-	${XDG_DATA_HOME}/lua
	awk	-	${XDG_DATA_HOME}/awk
)

