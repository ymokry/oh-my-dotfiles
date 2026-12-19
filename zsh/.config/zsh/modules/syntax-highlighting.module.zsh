() {
    local plugin="$ZSH_PLUGINS_DIR/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"

    # Loaded after zsh-vi-mode initialization and auto-suggestions via zsh-defer.
    # The shipped default theme uses ANSI colors, which follow the terminal's
    # TokyoNight palette; a dedicated theme overlay can be added separately.
    if [[ -r "$plugin" ]]; then
        source "$plugin"
    else
        print -u2 "zsh: required plugin not found or unreadable: $plugin"
    fi

}
