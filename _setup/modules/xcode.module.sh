# shellcheck shell=bash
# Setup xcode-select

if ! xcode-select -p &>/dev/null; then
    say "Installing Xcode Command Line Tools"

    if [[ "$(get_host_arch)" == arm ]]; then
        sudo softwareupdate --install-rosetta --agree-to-license
    fi

    xcode-select --install

    say "Confirm installation to proceed. The setup will continue automatically once finished"

    until xcode-select -p &>/dev/null; do
        sleep 5
    done

    say "Xcode Command Line Tools installation is finished"
fi
