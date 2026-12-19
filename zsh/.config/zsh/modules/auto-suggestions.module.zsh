function _init_auto_suggestions {
    local plugin="$ZSH_CONFIG/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"

    if [[ -r "$plugin" ]]; then
        source "$plugin"
    else
        print -u2 "zsh: required plugin not found or unreadable: $plugin"
    fi

    unfunction _init_auto_suggestions
}

_init_auto_suggestions
