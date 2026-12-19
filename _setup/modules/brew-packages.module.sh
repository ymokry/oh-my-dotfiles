# shellcheck shell=bash
# Install brew packages

# Make sure 'brew' command is available
if ! command -v brew &>/dev/null; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

say "Installing 'brew' packages"

BREW_FILE="$OMD/brew/.config/brew/Brewfile"

# Set pre-installation ENVs
if grep -q 'docker' "$BREW_FILE"; then
    export DOCKER_CONFIG="$HOME/.local/share/docker"
fi

brew bundle --quiet --file "$BREW_FILE"

say "Brew packages installation is finished"
