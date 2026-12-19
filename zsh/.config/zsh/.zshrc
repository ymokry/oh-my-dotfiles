# Uncomment to measure performance
# zmodload zsh/zprof

# ZSH_CONFIG is set by ~/.zshenv, which zsh sources automatically
ZSH_CONFIG="${ZSH_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"

required_source() {
    local file="$1"
    if [[ -r "$file" ]]; then
        source "$file"
    else
        print -u2 "zsh: required file not found or unreadable: $file"
        return 1
    fi
}

defer_source() {
    local file="$1"

    if [[ ! -r "$file" ]]; then
        print -u2 "zsh: required module not found or unreadable: $file"
        return 1
    fi

    if [[ -n ${ZSH_DEBUG-} ]]; then
        zsh-defer -1 -2 source "$file"
    else
        zsh-defer source "$file"
    fi
}

# Validate required plugins synchronously so missing submodules are visible
for plugin in \
    "$ZSH_CONFIG/plugins/zsh-defer/zsh-defer.plugin.zsh" \
    "$ZSH_CONFIG/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh" \
    "$ZSH_CONFIG/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" \
    "$ZSH_CONFIG/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" \
    "$ZSH_CONFIG/plugins/fzf-tab/fzf-tab.plugin.zsh"; do
    [[ -r "$plugin" ]] || print -u2 "zsh: required plugin not found or unreadable: $plugin"
done
unset plugin

# Check 'zsh' cache before other initializations
required_source "$ZSH_CONFIG/modules/cache.module.zsh" || return 1

# Keep above all the lazy-loaded modules
required_source "$ZSH_CONFIG/plugins/zsh-defer/zsh-defer.plugin.zsh" || return 1

# Have no idea when to do that
required_source "$ZSH_CONFIG/modules/history.module.zsh" || return 1

# Apply custom stuff when nothing else
# is left to do before lazy loading
required_source "$ZSH_CONFIG/keybindings.zsh" || return 1
required_source "$ZSH_CONFIG/aliases.zsh" || return 1

# Enable VIM mode
required_source "$ZSH_CONFIG/modules/vim.module.zsh" || return 1

# Always keep the last
# in the sync load sequence
required_source "$ZSH_CONFIG/modules/oh-my-posh.module.zsh" || return 1

# Lazy modules start here
# Set ZSH_DEBUG=1 to stop zsh-defer from suppressing module output
# Docker completions must be generated before compinit scans FPATH
defer_source "$ZSH_CONFIG/modules/docker.module.zsh"

# 'compinit' has the highest priority after that
defer_source "$ZSH_CONFIG/modules/completions.module.zsh"

# As per docs 'fzf' should be loaded
# after completions and before styling
defer_source "$ZSH_CONFIG/modules/fzf.module.zsh"

# Shell integrations and initializations,
# there's no particular order
defer_source "$ZSH_CONFIG/modules/cnf.module.zsh"
defer_source "$ZSH_CONFIG/modules/fnm.module.zsh"
defer_source "$ZSH_CONFIG/modules/zoxide.module.zsh"
defer_source "$ZSH_CONFIG/modules/bun.module.zsh"
defer_source "$ZSH_CONFIG/modules/bat.module.zsh"
defer_source "$ZSH_CONFIG/modules/superfile.module.zsh"

# Make late platform-specific interactive overrides (override.zsh)
defer_source "$ZSH_CONFIG/modules/override.module.zsh"

# Do suggestions and syntax highlighting
# when there's nothing else to be done
defer_source "$ZSH_CONFIG/modules/auto-suggestions.module.zsh"
defer_source "$ZSH_CONFIG/modules/syntax-highlighting.module.zsh"

# Uncomment to measure performance
# zprof
