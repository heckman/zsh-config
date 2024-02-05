
export PROMPT=' %1~ %# ' # let iterm integration do the fancy stuff

if [ $ITERM_SESSION_ID ]; then
    precmd() {
        echo -ne "\033]0;${PWD##*/}\007"
    }
fi
