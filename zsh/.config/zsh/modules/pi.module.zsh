function _init_pi {
    # Use custom pi config PATH
    if command -v pi >/dev/null 2>&1; then
        export PI_CODING_AGENT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/pi"
    fi

    unfunction _init_pi
}

_init_pi
