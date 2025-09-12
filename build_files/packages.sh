#!/bin/bash
# packages.sh
# Description: Script to install additional packages, flatpaks, etc.

set -euox pipefail

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/39/x86_64/repoview/index.html&protocol=https&redirect=1

# Install Flatpaks from the JSON file
jq -r '.install[]' "/ctx/build_files/flatpaks.json" | while read -r flatpak; do
    # Skip empty lines
    if [[ -z "$flatpak" ]]; then
        continue
    fi
    echo "Installing Flatpak: $flatpak"
    flatpak install -y flathub "$flatpak"
done

# this installs a package from fedora repos
# dnf5 install -y tmux 

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

# systemctl enable podman.socket
