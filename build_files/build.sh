#!/bin/bash

set -eou pipefail

# Changes needed to remove packages, flatpaks, etc.
echo "::group:: Applying changes from changes.sh"
/ctx/build_files/changes.sh
echo "::endgroup::"

### Install packages
echo "::group:: Installing additional packages from packages.sh"
/ctx/build_files/packages.sh
echo "::endgroup::"

