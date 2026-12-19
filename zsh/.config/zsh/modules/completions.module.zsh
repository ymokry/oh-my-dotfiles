function _init_completions {
    local completions="$ZSH_CONFIG/plugins/zsh-completions/src"

    if [ -d "$completions" ]; then
        FPATH="$completions:$FPATH"
    fi

    # Case insensitive completions
    zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
    # Colored completions
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
    # Set descriptions format to enable group support
    zstyle ':completion:*:descriptions' format '[%d]'
    # Disable sorting for `git checkout` completion
    zstyle ':completion:*:git-checkout:*' sort false
    # Disable default completion menu, so 'fzf-tab'
    # can capture the unambiguous prefix
    zstyle ':completion:*' menu no
    # Preview directory's content when using cd (including zoxide's cd wrapper)
    zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --all --tree --color=always -- "$realpath"'
    # To make 'fzf-tab' follow $FZF_DEFAULT_OPTS
    zstyle ':fzf-tab:*' use-fzf-default-opts yes

    # Load completions (deferred via zsh-defer; docker module runs before this,
    # fzf/fzf-tab modules run after compinit)
    local zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/.zcompdump"
    autoload -Uz compinit && compinit -d "$zcompdump"

    unfunction _init_completions
}

_init_completions
