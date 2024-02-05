#::: Web Aliases
# create aliases to our favourite websites
#
(){
	local -A sites=(
		[cbc]='https://www.cbc.ca/listen/live-radio?radio_one=ottawa&cbc_music=vancouver'
		[mail]='https://mail.google.com/'
		[cal]='https://calendar.google.com/'
		[hn]='https://news.ycombinator.com/news' # a trailing slash will make this fail
		[fb]='https://facebook.com/'
		[l.o]='https://outlook.com/' # with L's profile
		[l.a]='https://amazon.com/' # with L's profile
		[l.m]='https://mail.google.com/' # with L's profile
	)
	local browser='/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome'
	local profile=
	for name site in ${(kv)sites}; do
		if [[ ${name:0:2} == 'l.' ]]; then # use L's profile
			profile='Profile\ 1'
		else
			profile='Default'
		fi
		alias $name="$browser --profile-directory=$profile -app='$site'"
	done
}
#;;;
