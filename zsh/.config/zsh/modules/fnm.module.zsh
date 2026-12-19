() {
    if command -v fnm &>/dev/null; then
        local fnm_env
        if fnm_env="$(fnm env --use-on-cd --shell zsh 2>/dev/null)"; then
            eval "$fnm_env"
        else
            print -u2 "zsh: failed to initialize fnm environment"
        fi

        local completions_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/fnm"
        local completions_file="$completions_dir/_fnm"

        if [[ ! -s "$completions_file" ]] && mkdir -p -- "$completions_dir"; then
            local tmp_completions="$completions_file.tmp.$$"
            if fnm completions --shell zsh > "$tmp_completions"; then
                mv -f -- "$tmp_completions" "$completions_file"
            else
                rm -f -- "$tmp_completions"
            fi
        fi

        if ! type _fnm >/dev/null 2>&1 && [[ -r "$completions_file" && -s "$completions_file" ]]; then
            source "$completions_file"
        fi

        # Node.js is installed via setup, not during shell startup:
        #   fnm install --lts && fnm default lts-latest
    fi
}
