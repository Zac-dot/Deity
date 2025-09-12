# Additional just commands
deity-install: deity-flatpaks deity-unwanted-flatpaks

# Install curated apps via Flatpak
deity-flatpaks:
    #!/usr/bin/env bash
    set -euo pipefail

    echo "Getting list of Flatpaks..."
    xargs -a <(curl --retry 5 -sL ) flatpak --system -y install
    echo "Done with installing Flatpaks!"

# Removed pre-installed flatpaks that are
# Unwanted from bluefin-dx & bluefin installs
deity-unwanted-flatpaks:
    #!/usr/bin/env bash
    set -euo pipefail

    echo "Getting list of Flatpaks..."
    echo "TBD"
    echo "Done removing unneeded flatpaks"
