# Display system information
if (( $+aliases[fetch] )); then
  fetch
fi

# Initialize keychain if installed, loading all keys that have a .pub pair.
if (( $+commands[keychain] )); then
  local -a ssh_keys=( ~/.ssh/*.pub(N:r) )
  if (( $#ssh_keys )); then
    eval "$(keychain --eval --quiet "${ssh_keys[@]}")"
  fi
fi

