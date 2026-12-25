#!/bin/bash
# Downgrade all packages listed in a config file, in one pacman transaction.
#
# Usage: ./downgrade_packages.sh <config_file>
# Lines: <package> <version> [yes]    "yes" also adds the package to IgnorePkg

set -euo pipefail

if [[ ! -r "${1-}" ]]; then
    echo "Usage: $0 <config_file>" >&2
    exit 1
fi

pinned=()
unpinned=()
while read -r package version ignore _ || [[ -n "$package" ]]; do
    [[ -z "$package" || "$package" == \#* ]] && continue
    if [[ -z "$version" ]]; then
        echo "Error: no version given for $package" >&2
        exit 1
    fi
    if [[ "$ignore" == "yes" ]]; then
        pinned+=("$package=$version")
    else
        unpinned+=("$package=$version")
    fi
done < "$1"

command -v downgrade > /dev/null || paru -S --needed downgrade

# --latest takes the newest build of the given version instead of prompting.
# pacman still shows the transaction and asks before changing anything.
if (( ${#pinned[@]} )); then
    sudo downgrade --latest --ignore always "${pinned[@]}"
fi
if (( ${#unpinned[@]} )); then
    sudo downgrade --latest --ignore never "${unpinned[@]}"
fi
