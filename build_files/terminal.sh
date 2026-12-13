#!/bin/bash

set -ouex pipefail

echo "#######################################################################################################################"
echo "Running terminal script..."

# pgdev's build is already stripped: ~32 MB installed vs ~122 MB from the
# scottames/ghostty COPR, so no post-install strip step is needed.
dnf5 install -y --enablerepo=ghostty ghostty

# Ghostty 1.4+ ships its own Nautilus extension
# (/usr/share/nautilus-python/extensions/ghostty.py), which provides
# "Open in Ghostty" in Files. Do not also install
# nautilus-open-any-terminal configured for ghostty: both extensions
# register the same item and Files shows it twice.
# Ctrl+Alt+T comes from the GNOME custom keybinding in
# system_files/etc/dconf/db/local.d/00-gnome-defaults.conf.

ghostty +version
