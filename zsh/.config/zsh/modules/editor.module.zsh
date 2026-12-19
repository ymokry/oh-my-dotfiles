() {
    # Set Neovim as a default editor
    if (( $+commands[nvim] )); then
        export EDITOR="$commands[nvim]"
    else
        export EDITOR="vi"
    fi
    export VISUAL="$EDITOR"

}
