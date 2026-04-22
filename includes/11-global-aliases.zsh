#####
# {{{ GLOBAL ALIASES
#     for common utilities

# adapted from https://grml.org/zsh/zsh-lovers.html
# and
# and from github: seebi/zshrc/aliases.zsh
# which references zsh buch s.82 (z.B. find / ... NE)
# and http://rayninfo.co.uk/tips/zshtips.html

# not alias but where do I put it?
alias ag='alias | grep -E'

# {{{ count
alias -g CL='| wc -l'
#}}}
# {{{ copy to clipboard as well as print to stdout
alias -g C='| tee >(pbcopy)'
#}}}

# {{{ fmt
# format text too specified length
alias -g F=' | fmt -'
#}}}

# {{{ json
# run through jq to pretty print json
alias -g J='| jq'
#}}}

# {{{ grep
# `grep` is aliased elsewhere to our favourite flavour
# and the alias seems to be applied within the global alias
alias -g G='| grep'
alias -g GI='| grep -i'
alias -g GV='| grep -v'
alias -g GIV='| grep -iv'
alias -g GVI='| grep -iv'
alias -g EG='|& grep'
alias -g EGI='|& grep -i'
alias -g EGV='|& grep -v'
alias -g EGIV='|& grep -iv'
alias -g EGVI='|& grep -iv'
#}}}
# {{{ head
alias -g H='| head'
alias -g H1='| head -1'
alias -g HL='| head -20'
alias -g EH='|& head'
alias -g EH1='|& head -1'
alias -g EHL='|& head -20'
#}}}
# {{{ less
alias -g L='| less'
alias -g LS='| less -S'
alias -g EL='|& less'
alias -g ELS='|& less -S'
#}}}
# {{{ more, most
# alias -g M='| more'
# alias -g MM='| most'
# alias -g EM='|& more'
# alias -g EMM='|& most'
#}}}
# {{{ /dev/null
alias -g N='/dev/null'   # Null
alias -g NS='>/dev/null' # No Stdout
alias -g NE='2>/dev/null' # No stdErr
alias -g NO='&>/dev/null' # No Output
#}}}
# {{{ sort
alias -g SN='| sort -n' # Sort-Number
alias -g SR='| sort -r' # Sort-Reverse
alias -g SS='| sort -s' # Sort-Stable
alias -g SU='| sort -u' # Sort-Unique
#}}}
# {{{ tail
alias -g T='| tail'
alias -g T1='| tail -1'
alias -g TL='| tail -20'
alias -g ET='|& tail'
alias -g ET1='|& tail -1'
alias -g ETL='|& tail -20'
#}}}
# {{{ xargs
alias -g X='| xargs'
alias -g XG='| xargs grep'
alias -g X0='| xargs -0'
alias -g X0G='| xargs -0 grep'
#}}}
# {{{ miscellaneous
#}}}
# {{{ unused
# for now, from https://grml.org/zsh/zsh-lovers.html
# alias -g D="DISPLAY=:0.0"
# alias -g ED="export DISPLAY=:0.0"
# alias -g F=' | fmt -'
# alias -g Sk="*~(*.bz2|*.gz|*.tgz|*.zip|*.z)"
# alias -g NS='| sort -n'
# alias -g PIPE='|'
# alias -g R=' > /c/aaa/tee.txt '
# alias -g VM=/var/log/messages
#}}}

alias -g P='echo ${PWD:t}' # tail of pwd

#}}}

