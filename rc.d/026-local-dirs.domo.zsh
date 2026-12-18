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
	dev	-	/Volumes/Dev
	rep	REPOS	/Volumes/Dev/repos
	tmp	-	/Volumes/Dev/temp
	in	-	~/Incomming
	ds	-	~/Development
	sb	-	~/Sandbox
	cb	-	~/Chitbox
	dw	-	~/Drawer
	lua	-	${XDG_DATA_HOME}/lua
	awk	-	${XDG_DATA_HOME}/awk
)

## Network Drives
#
# There's a good chance these wont be mounted yet,
# so we won't use the function which checks if they exist.
#
export MOVIES_DIR="/Volumes/erik/Shows/Movies"
export TV_DIR="/Volumes/erik/Shows/TV"
export ONAIR_DIR="/Volumes/erik/Shows/TV currently airing"
hash -d movies="$MOVIES_DIR"
hash -d tv="$TV_DIR"
hash -d onair="$ONAIR_DIR"
