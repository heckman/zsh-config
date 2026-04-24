#::: Secrets
#    =======
# keep secrets somewhere else so they're not
# accidentally committed to the repository

#: API tokens
[[ -r "$HOME/.ssh/tokens" ]] && source "$HOME/.ssh/tokens"
#;

#;;;
