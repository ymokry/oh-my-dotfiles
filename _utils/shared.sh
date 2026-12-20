# shellcheck shell=bash
# Shared helpers. Requires OMD to be set by the entrypoint.

: "${OMD:?OMD must be set before sourcing shared.sh}"

timestamp() {
    date '+%Y-%m-%d %H:%M:%S'
}

say() {
    printf '[%s] %s\n' "$(timestamp)" "$*"
}

err() {
    printf '[%s] error: %s\n' "$(timestamp)" "$*" >&2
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
    SUDO_KEEPALIVE_PID=$!
    trap 'kill "$SUDO_KEEPALIVE_PID" 2>/dev/null || true' EXIT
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

get_brew_prefix() {
    case "$(get_host_arch)" in
    arm) printf '/opt/homebrew\n' ;;
    x86) printf '/usr/local\n' ;;
    esac
}

get_host_name() {
    local host
    host=$(get_host)

    case "$host" in
    mac) printf 'Machine\n' ;;
    linux) printf 'Satellite\n' ;;
    *) err "Unknown host detected" ;;
    esac
}

is_root_user() {
    [[ "${EUID:-$(id -u)}" -eq 0 ]]
}

is_gui_env() {
    [[ "$(get_host)" == mac ]]
}
