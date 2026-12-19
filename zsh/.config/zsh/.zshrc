# Interactive shell layer. Process-wide environment belongs in .zshenv.
# Load order: helpers -> required plugins/modules -> lazy integrations.

# Set ZSH_PROFILE=1 to profile shell startup
if [[ -n ${ZSH_PROFILE-} ]]; then
    zmodload zsh/zprof
fi

# ZSH_CONFIG, ZSH_PLUGINS_DIR, and ZSH_MODULES_DIR are set by ~/.zshenv
: "${ZSH_CONFIG:?ZSH_CONFIG is not set; source ~/.zshenv first}"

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
    "$ZSH_PLUGINS_DIR/zsh-defer/zsh-defer.plugin.zsh" \
    "$ZSH_PLUGINS_DIR/zsh-vi-mode/zsh-vi-mode.plugin.zsh" \
    "$ZSH_PLUGINS_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh" \
    "$ZSH_PLUGINS_DIR/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" \
    "$ZSH_PLUGINS_DIR/fzf-tab/fzf-tab.plugin.zsh"; do
    [[ -r "$plugin" ]] || print -u2 "zsh: required plugin not found or unreadable: $plugin"
done
unset plugin

# Check 'zsh' cache before other initializations
required_source "$ZSH_MODULES_DIR/cache.module.zsh" || return 1

# Lazy loader must be initialized before deferred modules
required_source "$ZSH_PLUGINS_DIR/zsh-defer/zsh-defer.plugin.zsh" || return 1

# History options and persistent history file
required_source "$ZSH_MODULES_DIR/history.module.zsh" || return 1

# Interactive keybindings and aliases (must load before lazy plugins)
required_source "$ZSH_CONFIG/keybindings.zsh" || return 1
required_source "$ZSH_CONFIG/aliases.zsh" || return 1

# Enable VIM mode
required_source "$ZSH_MODULES_DIR/vim.module.zsh" || return 1

# Prompt initialization must stay last in the sync sequence
required_source "$ZSH_MODULES_DIR/oh-my-posh.module.zsh" || return 1

# Lazy modules start here
# Set ZSH_DEBUG=1 to stop zsh-defer from suppressing module output
# Docker completions must be generated before compinit scans FPATH
defer_source "$ZSH_MODULES_DIR/docker.module.zsh"

# 'compinit' has the highest priority after that
defer_source "$ZSH_MODULES_DIR/completions.module.zsh"

# As per docs 'fzf' should be loaded
# after completions and before styling
defer_source "$ZSH_MODULES_DIR/fzf.module.zsh"

# Deferred shell integrations (no strict dependency between these)
defer_source "$ZSH_MODULES_DIR/cnf.module.zsh"
defer_source "$ZSH_MODULES_DIR/fnm.module.zsh"
defer_source "$ZSH_MODULES_DIR/zoxide.module.zsh"
defer_source "$ZSH_MODULES_DIR/bun.module.zsh"
defer_source "$ZSH_MODULES_DIR/bat.module.zsh"
defer_source "$ZSH_MODULES_DIR/superfile.module.zsh"

# Make late platform-specific interactive overrides (override.zsh)
defer_source "$ZSH_MODULES_DIR/override.module.zsh"

# Do suggestions and syntax highlighting
# when there's nothing else to be done
defer_source "$ZSH_MODULES_DIR/auto-suggestions.module.zsh"
defer_source "$ZSH_MODULES_DIR/syntax-highlighting.module.zsh"

if [[ -n ${ZSH_PROFILE-} ]]; then
    zprof
fi
