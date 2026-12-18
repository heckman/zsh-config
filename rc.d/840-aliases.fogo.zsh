
alias dm='display-mode 1 11'

alias port='sudo /opt/local/bin/port'


move-to-media(){
	for d in "$@"
	do
		rsync -av --remove-source-files --info=progress2 --exclude=".*" \
		"./$d" \
		'/Volumes/Media/Shows/,Incoming/' &&
		find "./$d" -name .DS_Store -delete &&
		find "./$d" -type d -empty -delete
	done
}


move-to-audiobooks(){
	for d in "$@"
	do
		rsync -av --remove-source-files --info=progress2 --exclude=".*" \
		"./$d" \
		'/Volumes/Audiobooks/,Unsorted/,Incoming/' &&
		find "./$d" -name .DS_Store -delete &&
		find "./$d" -type d -empty -delete
	done
}

