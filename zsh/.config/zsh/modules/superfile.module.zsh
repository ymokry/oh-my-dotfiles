function _init_superfile {
    if command -v spf &>/dev/null; then
        spf() {
            # Requires a superfile version with `path-list --lastdir-file`.
            # Older versions simply skip the lastdir/source handling below.
            local spf_last_dir=''
            if spf_last_dir="$(command spf path-list --lastdir-file 2>/dev/null)"; then
                [[ "$spf_last_dir" == /* ]] || spf_last_dir=''
            else
                spf_last_dir=''
            fi

            command spf "$@"
            local spf_status=$?

            if [[ -n "$spf_last_dir" && -f "$spf_last_dir" ]]; then
                zmodload zsh/stat
                local -i spf_file_mode
                zstat -A spf_file_mode +mode "$spf_last_dir"

                if [[ -O "$spf_last_dir" && -r "$spf_last_dir" ]] && (( (spf_file_mode & 8#022) == 0 )); then
                    . "$spf_last_dir"
                else
                    print -u2 "spf: refusing to source lastdir file with unsafe ownership or permissions: $spf_last_dir"
                fi

                rm -f -- "$spf_last_dir" &>/dev/null
            fi

            return $spf_status
        }
    fi

    unfunction _init_superfile
}

_init_superfile
