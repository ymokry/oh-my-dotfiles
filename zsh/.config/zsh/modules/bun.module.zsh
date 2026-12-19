function _init_bun() {
    export BUN_INSTALL="${XDG_DATA_HOME:-$HOME/.local/share}/bun"
    if [[ -d "$BUN_INSTALL/bin" ]]; then
        export PATH="$BUN_INSTALL/bin:$PATH"
    fi

    if command -v bun &>/dev/null; then
        local completions="$BUN_INSTALL/_bun"

        # Create if doesn't exist yet
        if [[ ! -s "$completions" ]] && mkdir -p -- "$BUN_INSTALL"; then
            local tmp_completions="$completions.tmp.$$"
            if bun completions > "$tmp_completions"; then
                mv -f -- "$tmp_completions" "$completions"
            else
                rm -f -- "$tmp_completions"
            fi
        fi

        if [[ -r "$completions" && -s "$completions" ]]; then
            source "$completions"
        fi
    fi

    unfunction _init_bun
}

_init_bun
