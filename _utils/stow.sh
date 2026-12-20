# shellcheck shell=bash
# Requires: _utils/shared.sh (OMD, `err` set by `setup`)

link_config() {
    local target="${1:-}"
    local target_dir="${2:-$HOME}"

    [[ -n "$target" ]] || err "Target arg required for 'stow' to link"
    command -v stow >/dev/null 2>&1 || err "'stow' is not installed or not in \$PATH"

    # -v: Verbose, -R: Restow, -d: Stow dir, -t: Target, --no-folding: link files only
    stow -v -R --no-folding -d "$OMD" -t "$target_dir" "$target"
}
