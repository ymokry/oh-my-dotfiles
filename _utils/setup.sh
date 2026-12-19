# shellcheck shell=bash
# Requires: _utils/shared.sh (OMD, OMD_CACHE set by `setup`)

OMD_SETUP_FLAG="$OMD_CACHE/.setup_done"

mark_setup_done() {
    printf '%s %s\n' "$(get_host)" "$(timestamp)" >"$OMD_SETUP_FLAG"
}

setup_done() {
    [[ -f "$OMD_SETUP_FLAG" ]] || return 1

    local recorded
    # IFS is scoped: the entrypoint sets IFS to newline/tab
    IFS=' ' read -r recorded _ <"$OMD_SETUP_FLAG" || return 1

    [[ "$recorded" == "$(get_host)" ]]
}

run_setup_module() {
    local name="$1"
    local file="$OMD/_setup/modules/$name.module.sh"

    [[ -f "$file" ]] || err "unknown setup module: '$name'"

    say "Module: $name"
    # shellcheck disable=SC1090
    source "$file"
}
