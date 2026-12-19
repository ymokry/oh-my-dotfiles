# Process-wide environment layer: loaded by every zsh invocation, including
# non-interactive shells. Keep interactive-only settings in .zshrc.

# Global path references
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# Disable macOS zsh session saving; must be set before /etc/zshrc
export SHELL_SESSIONS_DISABLE=1

# Zsh config root; also valid when loaded as ~/.zshenv
ZSH_CONFIG="${ZSH_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"
ZSH_PLUGINS_DIR="$ZSH_CONFIG/plugins"
ZSH_MODULES_DIR="$ZSH_CONFIG/modules"

# Keep PATH free of duplicate entries across shells and modules
typeset -U PATH

path_prepend() {
    local dir="$1"
    [[ -n "$dir" && -d "$dir" ]] || return 0
    export PATH="$dir:$PATH"
}

# List local executables
path_prepend "$HOME/.local/bin"

if [[ -f "$ZSH_CONFIG/.secret.zshenv" ]]; then
    zmodload zsh/stat
    zstat -A _secret_file_mode +mode "$ZSH_CONFIG/.secret.zshenv"

    if [[ ! -O "$ZSH_CONFIG/.secret.zshenv" ]]; then
        print -u2 "zsh: refusing to source secret file not owned by current user: $ZSH_CONFIG/.secret.zshenv"
    elif (( _secret_file_mode & 8#077 )); then
        print -u2 "zsh: refusing to source secret file with group/world permissions: $ZSH_CONFIG/.secret.zshenv"
        print -u2 "zsh: run: chmod 600 $ZSH_CONFIG/.secret.zshenv"
    else
        source "$ZSH_CONFIG/.secret.zshenv"
    fi

    unset _secret_file_mode
fi

# Open-source C/C++ package manager
# docs: https://github.com/microsoft/vcpkg
if [[ -d "$XDG_DATA_HOME/vcpkg" ]]; then
    export VCPKG_DISABLE_METRICS=1
    export VCPKG_ROOT="$XDG_DATA_HOME/vcpkg"
fi

# Homebrew must be initialized before toolchain modules that rely on it
source "$ZSH_MODULES_DIR/brew.module.zsh"

# Editor and process-wide toolchain environment
source "$ZSH_MODULES_DIR/editor.module.zsh"
source "$ZSH_MODULES_DIR/go.module.zsh"
source "$ZSH_MODULES_DIR/rust.module.zsh"
source "$ZSH_MODULES_DIR/yarn.module.zsh"
source "$ZSH_MODULES_DIR/pi.module.zsh"

# Bun install home (completion setup stays lazy in .zshrc)
export BUN_INSTALL="${XDG_DATA_HOME:-$HOME/.local/share}/bun"
path_prepend "$BUN_INSTALL/bin"

# Docker config home (completion setup stays lazy in .zshrc)
export DOCKER_CONFIG="${DOCKER_CONFIG:-${XDG_DATA_HOME:-$HOME/.local/share}/docker}"

# Less history file
export LESSHISTFILE="$XDG_CACHE_HOME/zsh/.lesshst"

# Optional platform-specific environment overrides (gitignored)
if [[ -r "$ZSH_CONFIG/override.env.zsh" ]]; then
    source "$ZSH_CONFIG/override.env.zsh"
fi
