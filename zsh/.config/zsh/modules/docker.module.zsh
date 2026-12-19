function _init_docker {
    # Set up `docker` completions if installed
    if command -v docker >/dev/null 2>&1; then
        export DOCKER_CONFIG="${XDG_DATA_HOME:-$HOME/.local/share}/docker"

        local completions_path="$DOCKER_CONFIG/completions"
        local completion_file="$completions_path/_docker"

        # Make sure completions are generated
        if [[ ! -s "$completion_file" ]] && mkdir -p -- "$completions_path"; then
            local tmp_file
            if tmp_file="$(mktemp "${TMPDIR:-/tmp}/docker-completion.XXXXXX")"; then
                if docker completion zsh > "$tmp_file"; then
                    mv -f -- "$tmp_file" "$completion_file"
                else
                    rm -f -- "$tmp_file"
                fi
            fi
        fi

        FPATH="$completions_path:$FPATH"
    fi

    unfunction _init_docker
}

_init_docker
