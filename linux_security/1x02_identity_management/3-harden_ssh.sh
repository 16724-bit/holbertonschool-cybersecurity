#!/bin/bash
CONFIG="$1"

for setting in "PermitRootLogin no" "PasswordAuthentication no" "PubkeyAuthentication yes"; do
    key=$(echo "$setting" | awk '{print $1}')
    if grep -qE "^#?\s*$key\b" "$CONFIG"; then
        sed -i -E "s|^#?\s*$key\b.*|$setting|" "$CONFIG"
    else
        echo "$setting" >> "$CONFIG"
    fi
done

if sshd -t; then
    systemctl reload ssh
fi
