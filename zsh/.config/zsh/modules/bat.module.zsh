function _init_bat {
    if command -v bat &>/dev/null; then
        local config theme_name
        if config="$(bat --config-file 2>/dev/null)" && [[ -f "$config" ]]; then
            theme_name="$(sed -n 's/^[[:space:]]*--theme[[:space:]]*=[[:space:]]*//p' "$config" | head -n 1)"
            theme_name="$(print -r -- "$theme_name" | sed \
                -e 's/^[[:space:]]*//' \
                -e 's/[[:space:]]*$//' \
                -e "s/^[\"']//" \
                -e "s/[\"']\$//")"
        fi

        if [[ -n "$theme_name" ]]; then
            local config_dir="${config:h}"
            local cache_dir="${BAT_CACHE_PATH:-${XDG_CACHE_HOME:-$HOME/.cache}/bat}"
            local cache_file="$cache_dir/themes.bin"

            if [[ ! -f "$cache_file" ]] ||
                [[ -n "$(command find "$config_dir/themes" -type f -newer "$cache_file" -print -quit 2>/dev/null)" ]]; then
                bat cache --build >/dev/null 2>&1 || print -u2 "zsh: failed to build bat cache"
            fi
        fi
    fi

    unfunction _init_bat
}

_init_bat
