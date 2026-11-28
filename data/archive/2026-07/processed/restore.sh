#!/bin/sh
set -eu
export LC_ALL=C
cd "$(dirname "$0")"

if [ "$#" -gt 1 ]; then
    printf 'Usage: %s [original-filename]\n' "$0" >&2
    exit 2
fi
requested=${1-}
found=0
temporary=''
trap 'if [ -n "$temporary" ]; then rm -f -- "$temporary"; fi' 0
trap 'exit 1' HUP INT TERM

while read -r digest name; do
    if [ -n "$requested" ] && [ "$requested" != "$name" ]; then
        continue
    fi
    found=1
    if [ -e "$name" ] || [ -L "$name" ]; then
        if ! printf '%s  %s\n' "$digest" "$name" | sha256sum --check --status; then
            printf 'Existing %s has a different checksum. Move it before restoring.\n' "$name" >&2
            exit 1
        fi
        printf 'Verified %s\n' "$name"
        continue
    fi

    temporary=$(mktemp "./.restore-XXXXXX")
    cat "parts/$name.part-"[0-9][0-9][0-9] > "$temporary"
    if ! printf '%s  %s\n' "$digest" "$temporary" | sha256sum --check --status; then
        printf 'The parts for %s failed SHA-256 verification.\n' "$name" >&2
        exit 1
    fi
    mv -- "$temporary" "$name"
    temporary=''
    printf 'Restored and verified %s\n' "$name"
done < SHA256SUMS

if [ "$found" -eq 0 ]; then
    printf 'No checksum entry for %s\n' "$requested" >&2
    exit 2
fi
