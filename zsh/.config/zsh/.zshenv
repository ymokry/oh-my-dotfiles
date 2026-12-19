# Global path references
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"

# Disable macOS zsh session saving; must be set before /etc/zshrc
export SHELL_SESSIONS_DISABLE=1

# Zsh config root; also valid when loaded as ~/.zshenv
ZSH_CONFIG="${ZSH_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"

# Keep PATH free of duplicate entries across shells and modules
typeset -U PATH

# List local executables
export PATH="$HOME/.local/bin:$PATH"

if [[ -f "$ZSH_CONFIG/.secret.zshenv" ]]; then
    zmodload zsh/stat
    zstat -A _secret_file_mode +mode "$ZSH_CONFIG/.secret.zshenv"

    if [[ ! -O "$ZSH_CONFIG/.secret.zshenv" ]]; then
        print -u2 "zsh: refusing to source secret file not owned by current user: $ZSH_CONFIG/.secret.zshenv"
    elif (( _secret_file_mode & 077 )); then
        print -u2 "zsh: refusing to source secret file with group/world permissions: $ZSH_CONFIG/.secret.zshenv"
        print -u2 "zsh: run: chmod 600 $ZSH_CONFIG/.secret.zshenv"
    else
        source "$ZSH_CONFIG/.secret.zshenv"
    fi

    unset _secret_file_mode
fi

# Open-source C/C++ package manager
# docs: https://github.com/microsoft/vcpkg
if [[ -d "$HOME/.local/share/vcpkg" ]]; then
    export VCPKG_DISABLE_METRICS=1
    export VCPKG_ROOT="$HOME/.local/share/vcpkg"
fi
