# environment variables
export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim

# custom command to open files and folder in their default GUI apps from terminal.
open() {
  if [ $# -eq 0 ]; then
    xdg-open . > /dev/null 2>&1 & disown
  else
    xdg-open "$@" > /dev/null 2>&1 & disown
  fi
}

# Path
typeset -U path PATH
path=(
  "$HOME/.cargo/bin"
  "$HOME/.local/bin"
  "$HOME/.local/share/gem/ruby/3.2.0/bin"
  "$HOME/.fzf/bin"
  "$HOME/go/bin"
  $path
  )

  export PATH
