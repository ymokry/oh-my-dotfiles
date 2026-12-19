() {
    # Use custom go PATH
    export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
    path_prepend "$GOPATH/bin"
}
