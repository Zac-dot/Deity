#!/bin/bash
# changes.sh
# Description: Script to apply changes to the base image such as removing packages, flatpaks, etc.

set -euox pipefail

# Use 'dnf5 remove' to uninstall default packages you don't want.
# Find the package names with 'rpm -qf /path/to/file' on your system.

# Removes unused GNOME Extensions to declutter the UI
dnf5 remove -y \
    gnome-shell-extension-launch-new-instance \
    gnome-shell-extension-apps-menu \
    gnome-shell-extension-window-list

# Remove Flatpaks from the JSON file
jq -r '.remove[]' "/ctx/build_files/flatpaks.json" | while read -r flatpak; do
    # Skip empty lines
    if [[ -z "$flatpak" ]]; then
        continue
    fi
    echo "Removing Flatpak: $flatpak"
    flatpak uninstall -y "$flatpak"
done