function _init_fnm() {
    if command -v fnm &>/dev/null; then
        # Expose fnm envs
        eval "$(fnm env --use-on-cd --shell zsh)"

        # Check if completions are initialized
        if ! type _fnm >/dev/null 2>&1; then
            eval "$(fnm completions --shell zsh)"
        fi

        # Check `node` installation
        if ! command -v node; then
            local default_node_version=22

            fnm install $default_node_version
        fi

        # --- Yarn (Classic v1 + Berry v2+) ---
        local YARN_HOME="$HOME/.local/share/yarn"

        # Classic: global packages dir. Berry: globalFolder (metadata, plugins, etc.)
        export YARN_GLOBAL_FOLDER="$YARN_HOME"
        # Classic only: global executables go to $YARN_PREFIX/bin
        export YARN_PREFIX="$YARN_HOME"

        # Both: downloaded package cache
        export YARN_CACHE_FOLDER="$HOME/.cache/yarn"

        # Berry only: make it respect YARN_CACHE_FOLDER instead of a cache under globalFolder
        export YARN_ENABLE_GLOBAL_CACHE="false"
        export YARN_ENABLE_MIRROR="false"

        # Yarn itself and globally installed executables
        export PATH="$YARN_HOME/yarn/bin:$PATH"
    fi
    unfunction _init_fnm
}

_init_fnm
