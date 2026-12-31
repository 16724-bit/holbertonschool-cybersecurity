#!/bin/bash
PKG="$1"
CONFIG="$2"

if ! dpkg -s "$PKG" >/dev/null 2>&1; then
    apt-get update && apt-get install -y "$PKG"
fi

if grep -q "pam_pwquality.so" "$CONFIG"; then
    sed -i -E 's/(pam_pwquality\.so.*)/\1 minlen=12 minclass=3/' "$CONFIG"
else
    echo "password requisite pam_pwquality.so retry=3 minlen=12 minclass=3" >> "$CONFIG"
fi
