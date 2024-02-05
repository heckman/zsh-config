
# open man page in yellow terminal window
mman() { for c in $@; do open x-man-page://$c; done; }

code-print() {
  if [[ -e "$1.pdf" ]]; then return 1; fi
  enscript -2r --fancy-header=heckman --highlight=javascript "$1" -o - | ps2pdf - "$1.pdf"
}

#……… archiving
alias untgz="tar xvzf "
alias ungz="gunzip "
function extract() {
     if [ -f "$1" ] ; then
         case "$1" in
             *.tar.bz2)   tar xvjf "$1"     ;;
             *.tar.gz)    tar xvzf "$1"     ;;
             *.bz2)       bunzip2 "$1"      ;;
             *.rar)       unrar x "$1"      ;;
             *.gz)        gunzip "$1"       ;;
             *.tar)       tar xvf "$1"      ;;
             *.tbz2)      tar xvjf "$1"     ;;
             *.tgz)       tar xvzf "$1"     ;;
             *.zip)       unzip "$1"        ;;
             *.Z)         uncompress "$1"   ;;
             *.7z)        7z x "$1"         ;;
             *)           echo "'$1' cannot be extracted by 'extract'" ;;
         esac
     else
         echo "'$1' is not a valid file"
     fi
}
#¬¬
