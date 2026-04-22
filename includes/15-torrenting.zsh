#::: Torrenting
#    ============

# Searches knaben.org using epic for term in arguments, or,
# if no arguments are given, reads terms from stdin,
# and opens each in turn, supposively in the background,
# but that feature seems broken in epic.
#
knaben(){
	local url='https://knaben.org/search/'
	if (($#))
	then open -a epic "${url}$*"
	else local term
		while read -r term
		do open -g -a epic "${url}${term}"
		done
	fi
}

#:: shows
#   ------------

knabnext(){ next-episode "${1:-$ONAIR_DIR}" | knaben; }

alias kn=knabnext

airing(){ episodes "$ONAIR_DIR"; }
next-airing(){ next-episode "$ONAIR_DIR"; }


# To list all episodes in tree under given directory (or PWD)
# finds all files containing the pattern /S[0-9][0-9]E[0-9][0-9]/
# or the pattern /[0-9][0-9][0-9][0-9].[0-9][0-9].[0-9][0-9]/
# and then prints them slightly reformatted:
#  1. dots, underscores, and dashes become spaces
#     (except for the dates, which are reformatted as YYYY-MM-DD)
#  2. repeated spaces are replaced by a single space
#  3. square brackets and their contents are removed
#  4. openning and closinng round brackets are removed
#     (but not their contents)

episodes(){
	local extension_re='(\.mkv|\.mp4)'
	fd --format '{/.}' '(S\d\dE\d\d|\d\d\d\d\.\d\d.\d\d).*'"$extension_re" "${@:-.}" |
	sed -E \
		-e 's/([0-9][0-9][0-9][0-9])\.([0-9][0-9])\.([0-9][0-9])/\1¬\2¬\3/g' \
		-e 's/[._-]/ /g' \
		-e 's/  */ /g' \
		-e 's/\[[^]]*\]|\(|\)//g' \
		-e 's/([0-9][0-9][0-9][0-9])¬([0-9][0-9])¬([0-9][0-9])/\1-\2-\3/g' \
	|
	sort
}

# To print next episode of each show found
# Uses the spec of the most-recent episode of each show found
# (which is everything starting with the resolution in the form /[0-9][0-9]*p/)
#
# Files with no season/episode info are treated as special cases,
# If they contain a date in the form /[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]/,
# Then the next episode name will be without both season/episode and date info.
# That's the best we can do because it's impossible to predict the next date.
#
next-episode(){
	episodes "$@" | awk '

function print_next(){
	if (!name) return
	if (season) {
		printf("%sS%0.2dE%0.2d %s\n",name, season, episode+1, spec)
	} else {
		printf("%s%s\n",name, spec)
	}
}
function set_episode(){
	name=n
	season=s
	episode=e
	match($0,/[0-9][0-9]*p.*$/)
	spec=substr($0,RSTART,RLENGTH)
	gsub(/\(|\)|(\[[^]]*\])/,"",spec)
}
{
	match($0,/S[0-9][0-9]E[0-9][0-9]/)
	if (RSTART) {
		s=substr(substr($0,RSTART,RLENGTH),2,2)
		e=substr(substr($0,RSTART,RLENGTH),5,2)
		n=substr($0,1,RSTART-1)
		if (n==name){
			if (s>=season && e>episode) set_episode()
		} else {
			print_next()
			set_episode()
		}
	} else {
		match($0,/[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]/)
		n=substr($0,1,RSTART-1)
		s=0
		set_episode()
	}
}
END{
	print_next()
}

	' | grep . # to return non-zero exit status when no episodes found
}

#;;

#;;;
