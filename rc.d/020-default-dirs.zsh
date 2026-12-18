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

	# default locations for official XDG Base Directories
	cfg	XDG_CONFIG_HOME		~/.config
	data	XDG_DATA_HOME		~/.local/share
	state	XDG_STATE_HOME		~/.local/state
	cache	XDG_CACHE_HOME		~/.cache

	# official XDG dirs that I don't use
	#   XDG_RUNTIME_DIR  /run/user/$UID (on systemd)
	#   XDG_DATA_DIRS    /usr/local/share:/usr/share
	#   XDG_CONFIG_DIRS  /etc/xdg

	# typical location for this unnoficial one
	bin	XDG_BIN_HOME		~/.local/bin

	# typical locations for user.dirs
	k	XDG_DESKTOP_DIR		~/Desktop
	d	XDG_DOCUMENTS_DIR	~/Documents
	y	XDG_DOWNLOAD_DIR	~/Downloads
	ms	XDG_MUSIC_DIR		~/Music
	pc	XDG_PICTURES_DIR	~/Pictures
	p	XDG_PROJECTS_DIR	~/Projects
	pb	XDG_PUBLICSHARE_DIR	~/Public
	tpl	XDG_TEMPLATES_DIR	~/Templates
	vid	XDG_VIDEOS_DIR		~/Videos

	# typical locations I use
	bak	-			~/Backups
	cld     -			~/Cloud
	img     -			~/Images
	mov     -			~/Movies
	tmp     -			~/Temp
	scn     -			~/Scans

	# other named directories I tend to use on every machine
	repos	REPOS	~/Repos
	local	-	~/.local
	zdd	-	$ZDOTDIR

	# some commonly mounted network drives
	movies	MOVIES_DIR	/Volumes/admin/Shows/Movies
	tv	TV_DIR		/Volumes/admin/Shows/TV
	onair	ONAIR_DIR	/Volumes/admin/Shows/TV\ currently\ airing

	tv	TV_DIR		/Volumes/admin/Shows/TV
)
