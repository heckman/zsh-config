


# from https://blog.mattclemente.com/2020/06/26/oh-my-zsh-slow-to-load/#how-to-test-your-shell-load-time
timezsh() {
	shell=${1-$SHELL}
	for i in $(seq 1 10); do /usr/bin/time $shell -i -c exit; done
}

alias plb=/usr/libexec/PlistBuddy

# print the bundle identifier of the specified application
function bundle-id(){
	local plist="/Applications/$1.app/Contents/Info.plist"
	if [[ -f "$plist" ]]; then
		/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$plist"
	else
		echo "No application called '$1'" >&2
	fi
}

# Requires: enscript (1.6.6), ps2pdf (ghostscript 9.26)
#
# print code, 2 pages per page, using custom header
#
(( $+commands[enscript] )) && (( $+commands[ps2pdf] )) && function code-print() {
	if [[ -e "$1.pdf" ]]; then return 1; fi
	enscript -2r --fancy-header=heckman --highlight=javascript "$1" -o - | ps2pdf - "$1.pdf"
}

function canonicalize ()
{
perl -MCwd -e 'print Cwd::realpath($ARGV[0]) . "\n"' "${1-.}"
}

alias webloc2url='/usr/libexec/PlistBuddy -c "Print URL"'

# prints the yaml frontmatter from a markdown file
#
function md2yaml ()
{
	awk 'BEGIN {f=0} NR==1 && /---/ {f=1;next}; f && /---/ {f=0}; f ' "$1"
}


function booklet()
{
	local source="$1"
	shift
	pdfjam \
		--keepinfo \
		--letterpaper \
		--landscape \
		--nup 2x1 \
		--signature "$(pdfcount "$source" 4)" \
		"$@" \
		-- "$source"
}


function checksha256()
{
# known key should be on the clipboard
	local file="$1"
	diff -s <(echo "$(/usr/local/bin/clipboard)  $file") <(shasum -a 256 "$1")
}


function gpg-lookup()
{
	local id="$1"
	test $# -eq 0 && { echo "specify an id"; return 1; }
	curl -s "http://keys.gnupg.net/pks/lookup?search=${id}&exact=on&options=mr&op=index"
}
function gpg-getkey()
{
	local id="$1"
	test $# -eq 0 && { echo "specify an id"; return 1; }
	gpglookup "$1" | awk -F: '/^pub:[0-9A-F]{40}:/{print $2}'
}
function formatkey(){
	# a filter
	tr '[:lower:]' '[:upper:]' | tr -d ' '
}


alias pk=peek
function peek(){
	if [[ -z $1 ]]
	then
		set - .
	fi
	for target in "$@"
	do
		unaliased="$(getTrueName "$target")"
		if [[ -d "$unaliased" ]]
		then
			echo "> ls -al '$unaliased'"
			ls -al "$unaliased"
		elif [[ -f "$unaliased" ]]
		then
			cat "$unaliased"
		else
			echo "# I don't know what to do with '$target'"
		fi
	done
}

function created() {
	stat -f'%SB' -t'%Y%m%dT%H%M%S%z' "$1" | tee >(pbcopy)
}

function oldest() {
	date -r "$(for file in "$@"; do stat -f%B "$file"; done | sort | head -1)" +%Y-%m-%dT%H:%M:%S%z
}

function random() {
	xxd -u -p -l "${1:-20}" /dev/urandom
}

# to campare direcotries of images
function diff-image-dirs () {
	diff -rq -x .DS_Store -x Thumbs.db -x Picasa.ini -x ZbThumbnail.info "$@"
}

# to url-encode strings
function urlencode () {
	jq -sRr "@uri" <<< "$@"
}




# TODO: make this a zsh script file rather than a function
function webloc2html() {
	local force=""
	local success=0
	if [[ "-f" == "${1}" ]]; then force="true"; shift; fi
	if [[ -z "${1}" ]]; then echo "error: must specify one or more webloc files" >&2; success=1; fi
	for in in "$@"; do
		if [[ ! -e "${in}" ]]; then echo "error: file '${in}' does not exist" >&2; success=1; fi
		if [[ ! -f "${in}" ]]; then echo "error: '${in}' is not a regular file" >&2; success=1; fi
		if [[ ! -r "${in}" ]]; then echo "error: cannot read file '${in}'" >&2; success=1; fi
		if [[ "${in%%.webloc}" == "${in}" ]]; then echo "error: '${in}' is not a webloc file" >&2; success=1; fi
		if [[ ${success} == 0 ]]; then
			local out="${in%%.webloc}.html"
			if [[ ! -e "${out}" ]] || [[ ! -z "${force}" ]]; then
				echo '<html>
		<html>
			<body onLoad="go();">
				<script>function go() { location.assign("'"$(xmllint --xpath "string(//*/string)" "${in}")"'"); }</script>
			</body>
	</html>' >! "${out}"
			else
				echo "error: '${out}' already exists. Use -f to force over-write." >&2;
				success=1
			fi
		fi
 done
 return "${success}"
}



# functions for editing timestamps

# utility function used in set_created
function toUSdate(){ # reads ISO date from std in
	sed -E 's|([0-9][0-9][0-9][0-9])-([0-9][0-9])-([0-9][0-9]).([0-9][0-9]:[0-9][0-9]:[0-9][0-9])|\2/\3/\1 \4|'
}
function add_missing_time(){ local time="${1:-12:00:00}"
	sed -E 's/^([0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9])$/\1T'"$time"'/'
}

function set_created(){ local iso_date="$1"; shift #...targets
	iso_date="$(add_missing_time <<<"$iso_date")"
	SetFile -d "$(toUSdate <<<"$iso_date")" "$@"
}
function set_modified(){ local iso_date="$1"; shift #...targets
	iso_date="$(add_missing_time <<<"$iso_date")"
	touch -d "$iso_date" "$@"
}
function set_timestamps(){
	set_created "$@"
	set_modified "$@"
}

function cp_created(){ local from="$1"; to="$2"
	local timestamp="$(stat -t "%D %T" -f '%SB' "$1")"
	SetFile -d "$timestamp" "$2"
}
function cp_modified(){ local from="$1"; to="$2"
	touch -r "$1" "$2"
}
function cp_timestamps(){ local from="$1"; to="$2"
	cp_created "$1" "$2"
	cp_modified "$1" "$2"
}

# grep the environment
function envgrep(){ envg "$@"; }
function envg(){
	gawk 'BEGIN{for(e in ENVIRON)print(e)}' |
	grep -E "$@" |
	gawk -ljson '
		   { v[$0]=ENVIRON[$0] }
		END{ if (length(v)) print json::to_json(v) }' |
	jq -S
}
