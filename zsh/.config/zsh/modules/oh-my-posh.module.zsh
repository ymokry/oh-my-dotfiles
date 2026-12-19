function _init_oh_my_posh {
    if [[ "$TERM_PROGRAM" != "Apple_Terminal" ]] && command -v oh-my-posh &>/dev/null; then
        local config="${XDG_CONFIG_HOME:-$HOME/.config}/oh-my-posh/config.yaml"
        eval "$(oh-my-posh init zsh --config "$config")"
    fi

    unfunction _init_oh_my_posh
}

_init_oh_my_posh
