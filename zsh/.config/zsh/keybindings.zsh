# History search
# zsh-vi-mode reinitializes keymaps on first prompt, so bind via its hooks.
if [[ -f "$ZSH_CONFIG/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh" ]]; then
    function zvm_after_init() {
        zvm_bindkey viins '^j' history-search-backward
        zvm_bindkey viins '^k' history-search-forward
    }

    function zvm_after_lazy_keybindings() {
        zvm_bindkey vicmd '^j' history-search-backward
        zvm_bindkey vicmd '^k' history-search-forward
    }
else
    bindkey '^j' history-search-backward
    bindkey '^k' history-search-forward
fi
