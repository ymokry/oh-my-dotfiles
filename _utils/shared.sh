# shellcheck shell=bash
# Shared helpers. Requires OMD to be set by the entrypoint.

: "${OMD:?OMD must be set before sourcing shared.sh}"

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
    case "$(uname -s)" in
    Darwin) printf 'mac\n' ;;
    Linux) printf 'linux\n' ;;
    *) err "unsupported host: $(uname -s)" ;;
    esac
}

get_host_arch() {
    case "$(uname -m)" in
    arm64 | aarch64 | armv7l | armv6l) printf 'arm\n' ;;
    x86_64 | amd64 | i386 | i686) printf 'x86\n' ;;
    *) err "unsupported architecture: $(uname -m)" ;;
    esac
}

get_package_manager() {
    local host
    host=$(get_host)

    case "$host" in
    mac) echo "brew" ;;
    linux) echo "apt" ;;
    *) err "Unknown host detected" ;;
    esac
}

get_host_name() {
    local host
    host=$(get_host)

    case "$host" in
    mac) echo "Machine" ;;
    linux) echo "Satellite" ;;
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
