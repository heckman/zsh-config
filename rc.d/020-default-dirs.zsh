###
### Named directories

# Overrides can be set by pre-defining `named_dirs`
# in the format described below.
#
# Therefore this file should be sourced after
# AFTER host-specific settings are made, but
# BEFORE and other files that use these named directories.


# Later settings override earlier ones.
#
# Variables are resolved first, then hashes, so that
# each hash is assigned to the last definition
# of the variable, if one is specified.
#
typeset -a directories
directories+=(
#       Each entry is an ordered triplet:
#
#	HASH	VARIABLE_NAME		DIRECTORY
#
#       where HASH or VARIABLE_NAME may be - meaning none.
#       If both are -, the entry is ignored.

	# default locations for official XDG dirs
	conf	XDG_CONFIG_HOME		~/.config
	data	XDG_DATA_HOME		~/.local/share
	state	XDG_STATE_HOME		~/.local/state
	cache	XDG_CACHE_HOME		~/.cache

	# typical location for this unnoficial one
	bin	XDG_BIN_HOME		~/.local/bin

	# typical locations for user.dirs
	k	XDG_DESKTOP_DIR		~/Desktop
	d	XDG_DOCUMENTS_DIR	~/Documents
	y	XDG_DOWNLOAD_DIR	~/Downloads
	m	XDG_MUSIC_DIR		~/Music
	p	XDG_PICTURES_DIR	~/Pictures
	pub	XDG_PUBLICSHARE_DIR	~/Public
	w	XDG_PROJECTS_DIR	~/Projects
	t	XDG_TEMPLATES_DIR	~/Templates
	v	XDG_VIDEOS_DIR		~/Videos

	# other named directories I tend to use on every machine
	r	REPOS	~/Repos
	l	-	~/.local
	z	-	$ZDOTDIR

	# some commonly mounted network drives
	movies	MOVIES_DIR	/Volumes/admin/Shows/Movies
	tv	TV_DIR		/Volumes/admin/Shows/TV
	onair	ONAIR_DIR	/Volumes/admin/Shows/TV\ currently\ airing

)
