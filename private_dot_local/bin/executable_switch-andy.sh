
#!/usr/bin/env bash

sudo -iu andy ssh-agent bash -s << 'EOF'
shopt -s nullglob
for key in ~/.ssh/*; do
  case "$key" in
    *.pub|*/config|*/known_hosts*|*/authorized_keys*|*/agent*) continue ;;
  esac

  if grep -q "PRIVATE KEY" "$key" 2>/dev/null; then
    ssh-add "$key" </dev/tty
  fi
done

exec "$SHELL" -l </dev/tty >/dev/tty 2>&1
EOF
