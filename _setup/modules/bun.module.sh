# shellcheck shell=bash
# Install BUN

if ! command -v bun &>/dev/null; then
    say "Installing bun"

    export BUN_INSTALL="${XDG_DATA_HOME:-$HOME/.local/share}/bun"

    curl --proto '=https' --tlsv1.2 -fsSL https://bun.sh/install | bash

    say "Bun installation is finished"
fi
