function _init_rust {
    local rust_path="${XDG_DATA_HOME:-$HOME/.local/share}/rust"

    export CARGO_HOME="$rust_path/cargo"
    export RUSTUP_HOME="$rust_path/rustup"

    if [[ -f "$CARGO_HOME/env" && -r "$CARGO_HOME/env" ]]; then
        source "$CARGO_HOME/env"
    fi

    unfunction _init_rust
}

_init_rust
