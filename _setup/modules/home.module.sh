# shellcheck shell=bash
# Make sure home directories are created so `stow` links only internals instead
# of entire directories.
# Format: "<dir>" to create only, "<dir>:<mode>" to also apply permissions.
home_dirs=(
    ".local"
    ".ssh:700"
)

for home_dir_item in "${home_dirs[@]}"; do
    IFS=: read -r home_dir_path home_dir_mode <<< "$home_dir_item"

    mkdir -p "$HOME/$home_dir_path"

    if [[ -n "$home_dir_mode" ]]; then
        chmod "$home_dir_mode" "$HOME/$home_dir_path"
    fi
done
