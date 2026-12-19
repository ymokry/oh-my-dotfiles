function _init_superfile {
    if command -v spf &>/dev/null; then
        spf() {
            # Ask the binary where it writes the lastdir file, so this works for every
            # installation method (Homebrew, package managers, manual install, ...)
            # assigned inside `if`: `export VAR="$(...)"` always reports success, so a
            # failed lookup would go unnoticed (SC2155)
            if SPF_LAST_DIR="$(command spf path-list --lastdir-file)"; then
                export SPF_LAST_DIR
            else
                SPF_LAST_DIR=''
            fi

            command spf "$@"
            local spf_status=$?

            if [[ -n "$SPF_LAST_DIR" && -f "$SPF_LAST_DIR" ]]; then
                zmodload zsh/stat
                local -i spf_file_mode
                zstat -A spf_file_mode +mode "$SPF_LAST_DIR"

                if [[ -O "$SPF_LAST_DIR" && -r "$SPF_LAST_DIR" ]] && (( (spf_file_mode & 8#022) == 0 )); then
                    . "$SPF_LAST_DIR"
                else
                    print -u2 "spf: refusing to source lastdir file with unsafe ownership or permissions: $SPF_LAST_DIR"
                fi

                rm -f -- "$SPF_LAST_DIR" &>/dev/null
            fi

            return $spf_status
        }
    fi

    unfunction _init_superfile
}

_init_superfile
