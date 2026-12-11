#!/bin/bash

set -ouex pipefail

echo "#######################################################################################################################"
echo "Running terminal script..."

# pgdev's build is already stripped: ~32 MB installed vs ~122 MB from the
# scottames/ghostty COPR, so no post-install strip step is needed.
dnf5 install -y --enablerepo=ghostty ghostty

# Nautilus context menu entry + Ctrl+Alt+T. Fedora patches the built-in
# "Open in Console" action to launch Ptyxis directly, so this is how Ghostty
# gets into Files.
dnf5 install -y --enablerepo=nautilus-open-any-terminal nautilus-open-any-terminal

ghostty +version
