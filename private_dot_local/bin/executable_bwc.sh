#!/bin/sh

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
export GPG_TTY=$(tty)

if ! rbw unlocked >/dev/null 2>&1; then
  rbw unlock || exit 1
fi

entry=$(rbw list | fzf --height=100% --reverse --prompt="Vault > ")
[ -z "$entry" ] && exit 0

secret=$(rbw get "$entry")
[ -z "$secret" ] && exit 1

printf '%s' "$secret" | wl-copy >/dev/null 2>&1

secret_hash=$(printf '%s' "$secret" | sha256sum)
unset secret

if command -v notify-send >/dev/null 2>&1; then
  notif_id=$(notify-send -p -a "Bitwarden" -t 3000 "Copied: $entry" "Clipboard will clear in 30s.")
fi

setsid -f sh -c '
  sleep 30
  current_hash=$(wl-paste -n 2>/dev/null | sha256sum)
  if [ "$current_hash" = "$1" ]; then
    wl-copy --clear
    if [ -n "$2" ]; then
      notify-send -r "$2" -a "Bitwarden" -t 2000 "Clipboard Cleared" "Removed secret for $3."
    fi
  fi
' _ "$secret_hash" "$notif_id" "$entry" </dev/null >/dev/null 2>&1

