#!/usr/bin/env sh
# shellcheck shell=sh
# Syntax-check zsh configuration files.

set -eu

REPO_ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
ZSH_CONFIG="$REPO_ROOT/zsh/.config/zsh"

check_files() {
    for file do
        zsh -n "$file" || exit 1
        printf 'ok: %s\n' "${file#"$REPO_ROOT"/}"
    done
}

if [ "$#" -gt 0 ]; then
    check_files "$@"
else
    check_files \
        "$ZSH_CONFIG/.zshenv" \
        "$ZSH_CONFIG/.zshrc" \
        "$ZSH_CONFIG/aliases.zsh" \
        "$ZSH_CONFIG/keybindings.zsh" \
        "$ZSH_CONFIG"/modules/*.zsh
fi
