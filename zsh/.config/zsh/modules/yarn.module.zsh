function _init_yarn() {
    local yarn_home="${XDG_DATA_HOME:-$HOME/.local/share}/yarn"

    # Classic: global packages dir. Berry: globalFolder (metadata, plugins, etc.)
    export YARN_GLOBAL_FOLDER="$yarn_home"
    # Classic only: global executables go to $YARN_PREFIX/bin
    export YARN_PREFIX="$yarn_home"

    # Both: downloaded package cache
    export YARN_CACHE_FOLDER="${XDG_CACHE_HOME:-$HOME/.cache}/yarn"

    # Berry only: make it respect YARN_CACHE_FOLDER instead of a cache under globalFolder
    export YARN_ENABLE_GLOBAL_CACHE="false"
    export YARN_ENABLE_MIRROR="false"

    # Globally installed executables
    if [[ -d "$YARN_PREFIX/bin" ]]; then
        export PATH="$YARN_PREFIX/bin:$PATH"
    fi

    unfunction _init_yarn
}

_init_yarn
