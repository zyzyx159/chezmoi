# start zoxide
if (( $+commands[zoxide] )); then
  eval "$(zoxide init --cmd cd zsh)" # lets you jump to frequently used directories.
fi

