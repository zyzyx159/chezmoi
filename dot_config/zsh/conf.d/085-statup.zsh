# Display system information
if (( $+aliases[fetch] )); then
  fetch
fi

# Initialize keychain if installed.
if (( $+commands[keychain] )); then
  eval "$(keychain --eval --quiet)"
fi
