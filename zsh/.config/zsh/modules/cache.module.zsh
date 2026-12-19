function _init_cache {
    local zsh_cache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"

    # Check 'zsh' cache directory
    if [[ ! -d "$zsh_cache" ]]; then
        mkdir -p -- "$zsh_cache"
    fi

    # Move completions cache to 'zsh' cache
    zstyle ':completion:*' cache-path "$zsh_cache/.zcompcache"

    unfunction _init_cache
}

_init_cache
