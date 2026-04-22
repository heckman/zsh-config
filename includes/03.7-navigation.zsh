#::: Navigation

#:: Navigation Aliases
#   ----------
# To be safe, use autocd only with paths starting with ~  .. or /
setopt AUTO_CD

alias '..'='cd ..'
alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias .1='cd ..'
alias .2='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'

alias ,='cd ~; cd -P'
alias ~='cd ~'
alias -- -='cd -'
alias 1='cd -'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'

# TODO : function does not belong in this file
function mkcd() { mkdir "$1" && cd "$1"; }
#;;
# TODO : PWD COPY does not belong in this file
#: PWD COPY
alias pc='pwd | pbcopy'
#;
#;;;

