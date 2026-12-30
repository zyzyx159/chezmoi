# Base aliases

alias ghpush="bash ~/.local/bin/GHPush.sh"
alias fetch="fastfetch" #whatever version of fetch I am using right now
alias lz="lazygit"
alias vi="nvim"
alias swandy="bash ~/.local/bin/switch-andy.sh"
alias cdr='cd "$(git rev-parse --show-toplevel)"'

# Kitty ssh
if [ "$TERM" = "xterm-kitty" ] && command -v kitty >/dev/null 2>&1; then
  alias ssh="kitty +kitten ssh"
else
  alias ssh="ssh"
fi

# LSD
if [ -x /usr/sbin/lsd ] || command -v lsd >/dev/null 2>&1; then
  _lsd_path="${:-/usr/sbin/lsd}"
  [[ ! -x "$_lsd_path" ]] && _lsd_path="$(command -v lsd)"

  alias ls="$_lsd_path --group-dirs first --icon=always"
  alias ll="$_lsd_path -lA --group-dirs first --icon=always"
else
  alias ls="ls --color=auto"
  alias ll="ls -la"
fi
