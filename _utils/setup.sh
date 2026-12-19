# shellcheck shell=bash
# Requires: _utils/shared.sh (OMD, OMD_CACHE set by `setup`)

OMD_SETUP_FLAG="$OMD_CACHE/.setup_history"

mark_setup_done() {
    printf '%s %s\n' "$(get_host)" "$(timestamp)" >"$OMD_SETUP_FLAG"
}

setup_done() {
    [[ -f "$OMD_SETUP_FLAG" ]] || return 1

    local recorded
    read -r recorded _ <"$OMD_SETUP_FLAG" || return 1

    [[ "$recorded" == "$(get_host)" ]]
}
