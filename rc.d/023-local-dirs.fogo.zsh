###
### Directoris particular to the HOST: fogo

typeset -a directories
directories+=(
#       Each entry is an ordered triplet:
#
#	HASH	VARIABLE_NAME		DIRECTORY
#
#       where HASH or VARIABLE_NAME may be - meaning none.
#       If both are -, the entry is ignored.
	# override them if they are in fact local direectories

	# these will override the predefined network locations,
	# if they exist (which they should),
	# otherwise they'll be ignored

	movies	MOVIES_DIR	~/Shows/Movies
	tv	TV_DIR		~/Shows/TV
	onair	ONAIR_DIR	~/Shows/TV\ currently\ airing

)
