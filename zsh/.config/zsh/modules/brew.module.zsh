() {
    local brew_bin

    if (( $+commands[brew] )); then
        brew_bin="$commands[brew]"
    else
        local candidate
        for candidate in \
            /opt/homebrew/bin/brew \
            /usr/local/bin/brew \
            /home/linuxbrew/.linuxbrew/bin/brew; do
            if [[ -x "$candidate" ]]; then
                brew_bin="$candidate"
                break
            fi
        done
    fi

    if [[ -n "$brew_bin" && -z "$HOMEBREW_PREFIX" ]]; then
        eval "$("$brew_bin" shellenv)"
    fi
}
