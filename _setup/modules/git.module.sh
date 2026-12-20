# shellcheck shell=bash
# Initialize git for dotfiles

if [ ! -d "$OMD/.git" ]; then
    say "Initializing git for dotfiles repository"

    git -C "$OMD" init -b main
    git -C "$OMD" remote get-url origin >/dev/null 2>&1 \
        || git -C "$OMD" remote add origin https://github.com/ymokry/oh-my-dotfiles.git
    git -C "$OMD" fetch origin
    git -C "$OMD" reset --mixed origin/main
    git -C "$OMD" branch --set-upstream-to=origin/main main

    say "Dotfiles repository initialization is finished"
fi
