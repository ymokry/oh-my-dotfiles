function _init_fnm() {
    if command -v fnm &>/dev/null; then
        # Expose fnm envs
        eval "$(fnm env --use-on-cd --shell zsh)"

        # Check if completions are initialized
        if ! type _fnm >/dev/null 2>&1; then
            eval "$(fnm completions --shell zsh)"
        fi

        # Node.js is installed via setup, not during shell startup:
        #   fnm install --lts && fnm default lts-latest
    fi
    unfunction _init_fnm
}

_init_fnm
