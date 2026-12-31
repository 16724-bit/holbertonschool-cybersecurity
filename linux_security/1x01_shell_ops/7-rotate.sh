#!/bin/bash
if [ ! -d "$1" ]; then
    exit 1
fi

dir="${1%/}"
mkdir -p "$dir/backups"

for file in "$dir"/*.log; do
    [ -e "$file" ] || continue
    size=$(stat -c%s "$file")
    if [ "$size" -gt 1024 ]; then
        gzip "$file"
        mv "$file.gz" "$dir/backups/"
    else
        echo "Skipping small file: $(basename "$file")"
    fi
done
