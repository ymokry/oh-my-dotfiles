function _init_override() {
    # Late interactive overrides (gitignored). Runs after integration modules
    # and before auto-suggestions/syntax-highlighting. Use override.env.zsh
    # in .zshenv for process-wide environment overrides.
    local override="$ZSH_CONFIG/override.zsh"

    if [[ -r "$override" ]]; then
        source "$override"
    fi

    unfunction _init_override
}

_init_override
