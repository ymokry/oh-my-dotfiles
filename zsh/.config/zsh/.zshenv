# Global path references
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"

# Zsh config root; also valid when loaded as ~/.zshenv
ZSH_CONFIG="${ZSH_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"

# Keep PATH free of duplicate entries across shells and modules
typeset -U PATH

# List local executables
export PATH="$HOME/.local/bin:$PATH"

if [[ -f "$ZSH_CONFIG/.secret.zshenv" ]]; then
    source "$ZSH_CONFIG/.secret.zshenv"
fi

# Open-source C/C++ package manager
# docs: https://github.com/microsoft/vcpkg
if [[ -d "$HOME/.local/share/vcpkg" ]]; then
    export VCPKG_DISABLE_METRICS=1
    export VCPKG_ROOT="$HOME/.local/share/vcpkg"
fi
