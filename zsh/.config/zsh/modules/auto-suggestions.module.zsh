() {
    local plugin="$ZSH_PLUGINS_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"

    if [[ -r "$plugin" ]]; then
        # TokyoNight muted comment color; completion fallback relies on compinit
        # (completions module is deferred earlier in the queue)
        ZSH_AUTOSUGGEST_STRATEGY=(history completion)
        ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#565f89'

        source "$plugin"
    else
        print -u2 "zsh: required plugin not found or unreadable: $plugin"
    fi

}
