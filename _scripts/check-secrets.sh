#!/usr/bin/env bash
# shellcheck shell=bash
# Scan tracked files for raw API keys and validate pi auth references.

set -Eeuo pipefail

REPO_ROOT="$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

status=0
key_patterns='sk-[A-Za-z0-9_-]{16,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|-----BEGIN ([A-Z ]+ )?PRIVATE KEY-----'

if matches="$(git grep -n -I -E -e "$key_patterns" -- . 2>/dev/null)"; then
    printf '%s\n' "$matches"
    printf 'error: raw key pattern found in tracked files\n' >&2
    status=1
fi

auth_file="pi/.config/pi/auth.json"
if [[ -f "$auth_file" ]]; then
    while IFS= read -r line; do
        if [[ ! "$line" =~ \"key\"[[:space:]]*:[[:space:]]*\"(!|op://) ]]; then
            printf '%s:%s\n' "$auth_file" "$line"
            printf 'error: auth key must be a command reference or op:// reference\n' >&2
            status=1
        fi
    done < <(grep -n -E '"key"[[:space:]]*:[[:space:]]*"' "$auth_file" || true)
fi

exit "$status"
