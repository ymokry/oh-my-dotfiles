# shellcheck shell=bash
# Install brew

brew_prefix="$(get_brew_prefix)"

if [[ ! -x "$brew_prefix/bin/brew" ]]; then
    say "Initializing brew"

    # Non-interactive run of the Homebrew installer
    # that doesn’t prompt for passwords
    export NONINTERACTIVE=1

    # Download and execute 'brew' installer
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    say "Brew installation is finished"
fi

# Make 'brew' available until zsh config is synced
eval "$("$brew_prefix/bin/brew" shellenv)"
