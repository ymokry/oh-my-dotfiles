#!/usr/bin/env bash
# shellcheck shell=bash
# Remove macOS '.DS_Store' files from this repository.

set -Eeuo pipefail
IFS=$'\n\t'

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

count=0

while IFS= read -r -d '' file; do
    rm -f -- "$file"
    printf 'removed %s\n' "${file#"$REPO_ROOT"/}"
    count=$((count + 1))
done < <(find "$REPO_ROOT" -name '.DS_Store' -type f -not -path '*/.git/*' -print0)

if (( count == 0 )); then
    printf 'No .DS_Store files found\n'
else
    printf 'Removed %d .DS_Store file(s)\n' "$count"
fi
