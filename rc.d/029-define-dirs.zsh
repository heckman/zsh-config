###
### Directories

# This file uses the contents of the `directories` array
# to export environment variables and hash directories.

# if `directories` exists,
# it must be an array of ordered triplets:
#
#   HASH_NAME  VARIABLE_NAME  DIRECTORY
#
# where HASH_NAME or VARIABLE_NAME may be - meaning none.
# If both are -, the entry is ignored.

# Variables are resolved first.
# For each DIRECTORY, if it exists or is likely and external mount
# ( /mnt/*, /run/*, /media/*, /var/*, /Volumes/*, //*, *:* ),
# then VARIABLE_NAME is exported with the value of DIRECTORY.
#
# If VARIABLE_NAME is -, then a temporary local variable is used
# to store the value of DIRECTORY for hashing.

# Hashes are assigned afterward, with each HASH_NAME
# assigned to the final value of each variable,
# either the

# Note that these variable may have already been defined elsewere,
# earlier, in which case there is not guarantee that they point
# to a valid directory, and will still be hashed as requested.


(){
	local hsh var dir
	local -A anonymous

	# export the variables, if the dirs exist
	# ( also check the for the dir in lower-case )
	# ( use local temporary variables in place of _ )
	for hsh var dir ( $directories ) {
		# don't check for existance for external mounts
		case $dir in
		/(mnt|run|media|var|Volumes)/*|//*|*:*) ;;
      		*) [[ -d $dir ]] || {
			[[ -d ${(L)dir} ]] && dir=${(L)dir}
		} || continue ;;
		esac
		if [[ $var == - ]]
		then anonymous[$hsh]=$dir
		else export $var=$dir
		fi
	}
	# hash the directory in each variable,
	# and each directory without a variable (-)
	for hsh var dir ( $directories ) {
		[[ $hsh == - ]] && continue
		if [[ $var == - ]]
		then
			(( ${+anonymous[$hsh]} )) || continue
			hash -d "$hsh"="${anonymous[$hsh]}"
		else
			(( ${(P)+var} )) || continue
			hash -d "$hsh"="${(P)var}"
		fi
	}
}
