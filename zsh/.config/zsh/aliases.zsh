# CLI aliases
alias c="clear"
alias f="spf"
alias g="lazygit"
alias ls="eza --color=auto"
alias v="nvim"
alias vim="nvim"

# Remove legacy aliases so re-sourcing works in an existing shell where
# the old aliases would otherwise be expanded while parsing the functions
unalias q t 2>/dev/null || true

q() {
    if [[ -n ${TMUX-} ]]; then
        tmux detach
    else
        exit
    fi
}

t() {
    if [[ -n ${TMUX-} ]]; then
        return 0
    fi

    if tmux has-session 2>/dev/null; then
        tmux attach
    else
        tmux new-session
    fi
}
