# Aliases to my own utitlies with frequently-used parameters,
# (functions too)

alias sudoedit='VISUAL=vim sudo -e'

alias nj='cd /Users/erik/dev/websites/public_gemini && code . && ./new'

alias jxa='/usr/bin/osascript -ss -l JavaScript'

# ssh hosts
for host in fogo coho mnrva
do alias $host="ssh $host"
done


# shortxcut to find album art
alias aart='itunes-art -s 600 -c ca -t album'


# mime types
alias mime-type='file --mime-type --brief'
alias mime='file --mime --brief'

