# shellcheck shell=bash

say "Setting up fresh Linux installation"

for module in home git rust bun; do
    run_setup_module "$module"
done

say "Linux setup is finished"
