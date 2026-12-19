# shellcheck shell=bash
# Requires: _utils/shared.sh (OMD, `err` set by `setup`)

link_config() {
    if ! command -v stow >/dev/null 2>&1; then
        err "'stow' is not installed or not in \$PATH"
    fi

    local target=$1
    local user=${2:-$HOME}

    if [ -z "$target" ]; then
        err "Target arg required for 'stow' to link"
    fi

    # -v: Verbose, -R: Restow, -d: Stow dir, -t: Target
    stow -v -R -d "$OMD" -t "$user" "$target"
}
