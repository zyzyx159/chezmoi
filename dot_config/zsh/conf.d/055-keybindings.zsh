# Enable application mode when zle is active so terminfo values are valid
if (( ${+terminfo[smkx]} && ${+terminfo[rmkx]} )); then
  autoload -Uz add-zle-hook-widget
  function zle_application_mode_start { echoti smkx }
  function zle_application_mode_stop { echoti rmkx }
  add-zle-hook-widget -Uz zle-line-init zle_application_mode_start
  add-zle-hook-widget -Uz zle-line-finish zle_application_mode_stop
fi

# Standard navigation keys via terminfo
[[ -n "${terminfo[khome]}" ]] && bindkey "${terminfo[khome]}" beginning-of-line             # Home
[[ -n "${terminfo[kend]}"  ]] && bindkey "${terminfo[kend]}"  end-of-line                   # End
[[ -n "${terminfo[kdch1]}" ]] && bindkey "${terminfo[kdch1]}" delete-char                   # Delete
[[ -n "${terminfo[kpp]}"   ]] && bindkey "${terminfo[kpp]}"   beginning-of-buffer-or-history # Page Up
[[ -n "${terminfo[knp]}"   ]] && bindkey "${terminfo[knp]}"   end-of-buffer-or-history       # Page Down

# Ctrl + Arrow keys
[[ -n "${terminfo[kLFT5]}" ]] && bindkey "${terminfo[kLFT5]}" backward-word                 # Ctrl + Left
[[ -n "${terminfo[kRIT5]}" ]] && bindkey "${terminfo[kRIT5]}" forward-word                  # Ctrl + Right
[[ -n "${terminfo[kUP5]}"  ]] && bindkey "${terminfo[kUP5]}"  up-line-or-search             # Ctrl + Up
[[ -n "${terminfo[kDN5]}"  ]] && bindkey "${terminfo[kDN5]}"  down-line-or-search           # Ctrl + Down

# Ctrl + Delete / Backspace (word deletion)
[[ -n "${terminfo[kDC5]}"  ]] && bindkey "${terminfo[kDC5]}"  kill-word                     # Ctrl + Delete
bindkey '^H' backward-kill-word                                                             # Ctrl + Backspace (Kitty)

