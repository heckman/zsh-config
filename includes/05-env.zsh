# adapted from
# https://github.com/marlonrichert/zsh-launchpad/blob/main/.config/zsh/rc.d/04-env.zsh
#
# Environment variables
#

#% locale
export LANG="en_CA.UTF-8"
export LC_ALL="en_CA.UTF-8"
#%

#% homebrew
export HOMEBREW_PREFIX="/opt/homebrew";
export HOMEBREW_CELLAR="/opt/homebrew/Cellar";
export HOMEBREW_REPOSITORY="/opt/homebrew";
#%



# ## set an environment variable for each file in a directory
# ## the name of the file is the name of the variable
# ## to the content of the file is the value of the variable
# (){ local dir=$1 variable= value=
# 	if [[ -d $dir ]]; then
# 		for file in $dir/*; do
# 			# use awk to remove comments and blank lines
# 			value=$(awk '
# 				# skip blank lines and lines are only comments
# 				/^[[:space:]]*#|^[[:space:]]*$/{next}
# 				# remove inline comments
# 				{sub("[[:space:]]*#.*$","");print}
# 				' $file)
# 			if [[ -n $value ]]; then
# 				variable="${file##*/}"
# 				echo $variable=$value
# 			else
# 				echo "error: no value found secret $variable" >&2
# 				echo "       in file $file" >&2
# 			fi
# 		done
# 	fi
# } ~/.ssh/secrets # because the .ssh directory shall not be shared
#%


#% pager
export PAGER='less'
#%w


#% editor
if [[ -n "$SSH_CONNECTION" ]]; then
	export EDITOR='vim'
else
	export EDITOR='code'
fi
export VISUAL=$EDITOR
#%

