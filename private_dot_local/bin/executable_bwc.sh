#!/bin/sh
entry=$(rbw list | fzf --height=100% --reverse --prompt="Vault > ")
[ -z "$entry" ] && exit 0

secret=$(rbw get "$entry")
[ -z "$secret" ] && exit 1

# Detach wl-copy from the overlay's PTY so it doesn't block exit
printf '%s' "$secret" | setsid -f wl-copy >/dev/null 2>&1

if command -v notify-send >/dev/null 2>&1; then
  notif_id=$(notify-send -p -a "Bitwarden" -t 3000 "Copied: $entry" "Clipboard will clear in 30s.")
fi

# Run the 30-second wipe in a completely detached session
setsid -f sh -c '
  sleep 30
  if [ "$(wl-paste -n 2>/dev/null)" = "$1" ]; then
    wl-copy --clear
    if [ -n "$2" ]; then
      notify-send -r "$2" -a "Bitwarden" -t 2000 "Clipboard Cleared" "Removed secret for $3."
    fi
  fi
' _ "$secret" "$notif_id" "$entry" </dev/null >/dev/null 2>&1

