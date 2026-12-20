# shellcheck shell=bash
# Install brew packages

# Make sure 'brew' command is available
brew_prefix="$(get_brew_prefix)"

if ! command -v brew >/dev/null 2>&1; then
    eval "$("$brew_prefix/bin/brew" shellenv)"
fi

say "Installing 'brew' packages"

brew_file="$OMD/brew/.config/brew/Brewfile"
[[ -f "$brew_file" ]] || err "Brewfile not found: '$brew_file'"

# Set pre-installation ENVs
if grep -q 'docker' "$brew_file"; then
    export DOCKER_CONFIG="${XDG_DATA_HOME:-$HOME/.local/share}/docker"
fi

brew bundle install --quiet --file="$brew_file"

say "Brew packages installation is finished"
