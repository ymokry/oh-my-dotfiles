# Global path references
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"

# List local executables
export PATH="$HOME/.local/bin:$PATH"

if [[ -f "$ZSH_CONFIG/.secret.zshenv" ]]; then
    source $ZSH_CONFIG/.secret.zshenv
fi

if [[ -d "$HOME/.local/vcpkg" ]]; then
    export VCPKG_ROOT="$HOME/.local/vcpkg"
fi
