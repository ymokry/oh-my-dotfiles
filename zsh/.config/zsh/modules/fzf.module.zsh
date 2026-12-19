function _init_fzf() {
    if command -v fzf &>/dev/null; then
        # Apply 'tokyonight_night' color theme
        # https://github.com/folke/tokyonight.nvim/blob/main/extras/fzf/tokyonight_night.sh
        export FZF_DEFAULT_OPTS='
            --layout=reverse
            --preview-window="border-rounded"
            --border="rounded"
            --info="right"
            --prompt="❱ "
            --marker="◆"
            --pointer="❱"
            --separator="─"
            --scrollbar="┃"
            --color=fg+:#c0caf5
            --color=fg:#c0caf5
            --color=query:#c0caf5
            --color=bg+:#283457
            --color=bg:#1a1b26
            --color=gutter:#1a1b26
            --color=hl:#2ac3de
            --color=hl+:#2ac3de
            --color=prompt:#2ac3de
            --color=marker:#ff007c
            --color=spinner:#ff007c
            --color=pointer:#ff007c
            --color=info:#545c7e
            --color=border:#27a1b9
            --color=scrollbar:#27a1b9
            --color=separator:#ff9e64
            --color=header:#ff9e64'

        # Replace default 'find' command used to 'fzf'
        if command -v fd &>/dev/null; then
            export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
            export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
            export FZF_ALT_C_COMMAND='fd --type d --strip-cwd-prefix --hidden --follow --exclude .git'

            # Use 'fd' (https://github.com/sharkdp/fd) for listing path candidates.
            # - The first argument to the function ($1) is the base path to start traversal
            # - See the source code (completion.{bash,zsh}) for the details.
            _fzf_compgen_path() {
                fd --hidden --follow --exclude ".git" . "$1"
            }

            # Use 'fd' to generate the list for directory completion
            _fzf_compgen_dir() {
                fd --type d --hidden --follow --exclude ".git" . "$1"
            }
        else
            _fzf_compgen_path() {
                command find -L "$1" \
                    -name .git -prune -o -name .hg -prune -o -name .svn -prune -o \
                    \( -type d -o -type f -o -type l \) \
                    -a -not -path "$1" -print 2>/dev/null | sed 's@^\./@@'
            }

            _fzf_compgen_dir() {
                command find -L "$1" \
                    -name .git -prune -o -name .hg -prune -o -name .svn -prune -o \
                    -type d -a -not -path "$1" -print 2>/dev/null | sed 's@^\./@@'
            }
        fi

        _fzf_dir_preview_cmd() {
            if command -v eza &>/dev/null; then
                print -r -- 'eza --tree --color=always -- {} | head -n 200'
            else
                print -r -- 'command ls -la -- {} | head -n 200'
            fi
        }

        _fzf_file_preview_cmd() {
            if command -v bat &>/dev/null; then
                print -r -- 'bat -n --color=always --line-range :500 -- {}'
            else
                print -r -- 'head -n 500 -- {} 2>/dev/null'
            fi
        }

        _fzf_preview_cmd() {
            print -r -- "if [ -d {} ]; then $(_fzf_dir_preview_cmd); else $(_fzf_file_preview_cmd); fi"
        }

        # Better previews
        export FZF_CTRL_T_OPTS="--preview '$(_fzf_preview_cmd)'"
        export FZF_ALT_C_OPTS="--preview '$(_fzf_dir_preview_cmd)'"

        # Advanced customization of 'fzf' options via _fzf_comprun function
        # - The first argument to the function is the name of the command.
        # - You should make sure to pass the rest of the arguments ($@) to fzf.
        _fzf_comprun() {
            local command="$1"
            shift

            case "$command" in
            cd) fzf --preview "$(_fzf_dir_preview_cmd)" "$@" ;;
            export | unset) fzf --preview "printenv -- {}" "$@" ;;
            ssh) fzf --preview 'dig {}' "$@" ;;
            *) fzf --preview "$(_fzf_preview_cmd)" "$@" ;;
            esac
        }

        local fzf_init
        if fzf_init="$(fzf --zsh 2>/dev/null)"; then
            eval "$fzf_init"
        else
            print -u2 "zsh: fzf does not support '--zsh' (requires fzf >= 0.48); skipping fzf shell integration"
        fi

        local fzf_tab_plugin="$ZSH_CONFIG/plugins/fzf-tab/fzf-tab.plugin.zsh"
        if [[ -r "$fzf_tab_plugin" ]]; then
            source "$fzf_tab_plugin"
        else
            print -u2 "zsh: required plugin not found or unreadable: $fzf_tab_plugin"
        fi
    fi
    unfunction _init_fzf
}

_init_fzf
