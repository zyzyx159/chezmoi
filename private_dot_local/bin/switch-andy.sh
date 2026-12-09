#!/usr/bin/env bash

sudo -iu andy ssh-agent "$SHELL" -ic '
  shopt -s nullglob
  for key in ~/.ssh/*; do
    # Skip public keys, config, known_hosts, and agent files
    case "$key" in
      *.pub|*/config|*/known_hosts*|*/authorized_keys*|*/agent*) continue ;;
    esac

    # Add only valid private keys
    if grep -q "PRIVATE KEY" "$key" 2>/dev/null; then
      ssh-add "$key"
    fi
  done

  # Start your interactive shell with the loaded keys
  exec "$SHELL" -l
'

