# History
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=$HISTSIZE

setopt extended_history       # Record timestamps & duration
setopt share_history          # Share history live across Kitty windows (implies append_history)
setopt hist_ignore_space      # Ignore commands starting with a space
setopt hist_ignore_all_dups   # Delete older duplicate entries when a new one is added
setopt hist_save_no_dups      # Don't write duplicate entries to the history file
setopt hist_find_no_dups      # Do not display duplicates when searching
setopt hist_reduce_blanks     # Remove superfluous blanks before recording

