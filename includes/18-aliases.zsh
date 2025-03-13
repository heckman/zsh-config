# Aliases to my own utitlies with frequently-used parameters,
# (functions too)


# shortxcut to find album art
alias aart='itunes-art -s 600 -c ca -t album'

# gerenate markdown for a movie from IMDB
# might add this as a feature to the imdb utility
immd(){ imdb m "$@" | sed -E 's/\*\*The ([^*]+)\*\*/**\1, The**/' | tee /dev/stderr | pbcopy; }
