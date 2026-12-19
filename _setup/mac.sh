# shellcheck shell=bash

say "Setting up fresh macOS installation"

for module in home xcode git brew rust bun defaults brew-packages; do
    run_setup_module "$module"
done

say "macOS setup is finished"
