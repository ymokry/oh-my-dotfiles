function _init_syntax-highlighting {
    local plugin="$ZSH_CONFIG/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"

    if [[ -r "$plugin" ]]; then
        source "$plugin"
    else
        print -u2 "zsh: required plugin not found or unreadable: $plugin"
    fi

    unfunction _init_syntax-highlighting
}

_init_syntax-highlighting
