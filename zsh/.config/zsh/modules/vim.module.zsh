function _init_vim {
    local plugin="$ZSH_CONFIG/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh"

    if [[ -r "$plugin" ]]; then
        # Set initial Oh My Posh Vi mode to INSERT
        export OMP_VI_MODE="I"

        function set_omp_vi_mode {
            OMP_VI_MODE="$1"

            # Repaint only when running inside a ZLE widget (not during plugin init)
            # and only when oh-my-posh actually registered its repaint widget
            # (it is skipped in Apple Terminal and may be absent if OMP is missing)
            if [[ -n $WIDGET ]] && (( $+widgets[omp_repaint_prompt] )); then
                zle omp_repaint_prompt
            fi
        }

        function zvm_config() {
            # Start every new prompt in INSERT, even if the last command ran from NORMAL.
            ZVM_LINE_INIT_MODE=$ZVM_MODE_INSERT
            # Disable the cursor style feature
            ZVM_CURSOR_STYLE_ENABLED=false
            # CHANGE STYLES FOR VISUAL MODE
            ZVM_VI_HIGHLIGHT_FOREGROUND="#C0CAF5"
            ZVM_VI_HIGHLIGHT_BACKGROUND="#283457"
            # Optional: make yanks available to other apps.
            ZVM_SYSTEM_CLIPBOARD_ENABLED="true"
        }

        function zvm_after_select_vi_mode() {
            case $ZVM_MODE in
            $ZVM_MODE_NORMAL)
                set_omp_vi_mode N
                ;;
            $ZVM_MODE_INSERT)
                set_omp_vi_mode I
                ;;
            $ZVM_MODE_VISUAL)
                set_omp_vi_mode V
                ;;
            $ZVM_MODE_VISUAL_LINE)
                set_omp_vi_mode V-L
                ;;
            $ZVM_MODE_REPLACE)
                set_omp_vi_mode R
                ;;
            esac
        }

        source "$plugin"
    else
        print -u2 "zsh: required plugin not found or unreadable: $plugin"
    fi

    unfunction _init_vim
}

_init_vim
