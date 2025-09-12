#!/bin/bash

set -eoux pipefail

# Changes needed to remove packages, flatpaks, etc.
echo "::group:: Applying changes from changes.sh"
/ctx/changes.sh
echo "::endgroup::"

### Install packages
echo "::group:: Installing additional packages from packages.sh"
/ctx/packages.sh
echo "::endgroup::"

