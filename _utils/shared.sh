timestamp() {
    echo $(date '+%Y-%m-%d %H:%M:%S')
}

say() {
    echo "[$(timestamp)] $1"
}

err() {
    say "Error: $1" >&2
    exit 1
}

keep_sudo_active() {
    sudo -v || err "sudo privileges are required"

    # Refresh the sudo timestamp in the background for as long as possible.
    # The loop ends quietly once sudo can no longer be refreshed.
    while sudo -n true 2>/dev/null; do
        sleep 60
        kill -0 "$$" 2>/dev/null || exit 0
    done &
}

get_host() {
    local os
    os=$(uname)

    case "$os" in
    Darwin) echo "mac" ;;
    Linux) echo "rpi" ;;
    *) err "Unknown host detected" ;;
    esac
}

get_package_manager() {
    local host
    host=$(get_host)

    case "$host" in
    mac) echo "brew" ;;
    rpi) echo "apt" ;;
    *) err "Unknown host detected" ;;
    esac
}

get_host_name() {
    local host
    host=$(get_host)

    case "$host" in
    mac) echo "Machine" ;;
    rpi) echo "Satellite" ;;
    *) err "Unknown host detected" ;;
    esac
}

is_root_user() {
    [[ "${EUID:-$(id -u)}" -eq 0 ]]
}

is_gui_env() {
    if [ "$(get_host)" = "mac" ]; then
        return 0
    else
        return 1
    fi
}
