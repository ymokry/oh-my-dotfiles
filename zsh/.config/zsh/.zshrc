# Uncomment to measure performance
# zmodload zsh/zprof

# ZSH_CONFIG is set by ~/.zshenv, which zsh sources automatically
ZSH_CONFIG="${ZSH_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"

# Keep on top because other modules
# may rely on brew formulae
source "$ZSH_CONFIG/modules/brew.module.zsh"

# Set global EDITOR and VISUAL
source "$ZSH_CONFIG/modules/editor.module.zsh"

# Check 'zsh' cache before other initializations
source "$ZSH_CONFIG/modules/cache.module.zsh"

# Keep above all the lazy-loaded modules
source "$ZSH_CONFIG/plugins/zsh-defer/zsh-defer.plugin.zsh"

# Have no idea when to do that
source "$ZSH_CONFIG/modules/history.module.zsh"

# Apply custom stuff when nothing else
# is left to do before lazy loading
source "$ZSH_CONFIG/keybindings.zsh"
source "$ZSH_CONFIG/aliases.zsh"

# Enable VIM mode
source "$ZSH_CONFIG/modules/vim.module.zsh"

# Always keep the last
# in the sync load sequence
source "$ZSH_CONFIG/modules/oh-my-posh.module.zsh"

# Lazy modules start here
# Docker completions must be generated before compinit scans FPATH
zsh-defer source "$ZSH_CONFIG/modules/docker.module.zsh"

# 'compinit' has the highest priority after that
zsh-defer source "$ZSH_CONFIG/modules/completions.module.zsh"

# As per docs 'fzf' should be loaded
# after completions and before styling
zsh-defer source "$ZSH_CONFIG/modules/fzf.module.zsh"

# Shell integrations and initializations,
# there's no particular order
zsh-defer source "$ZSH_CONFIG/modules/cnf.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/fnm.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/yarn.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/zoxide.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/bun.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/bat.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/superfile.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/rust.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/go.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/pi.module.zsh"

# Make platform specific overrides
zsh-defer source "$ZSH_CONFIG/modules/override.module.zsh"

# Do suggestions and syntax highlighting
# when there's nothing else to be done
zsh-defer source "$ZSH_CONFIG/modules/auto-suggestions.module.zsh"
zsh-defer source "$ZSH_CONFIG/modules/syntax-highlighting.module.zsh"

# Uncomment to measure performance
# zprof
