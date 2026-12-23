#!/bin/bash

set -ouex pipefail

echo "#######################################################################################################################"
echo "Running core-packages script..."

# Zsh
dnf5 install -y \
  zsh \
  zsh-autosuggestions

# Wine
# dnf5 install -y \
#   dotnet-sdk-8.0

# Install Microsoft fonts
# The dawid/better_fonts COPR does not provide mscorefonts for Fedora and
# only ships free replacements. The mscorefonts2 installer downloads the
# original Microsoft Core fonts (including Trebuchet MS) and ClearType
# fonts from Source Forge in its post-install script. Keep the download
# pinned so an upstream change cannot silently alter the image.
MSTT_RPM="/tmp/msttcore-fonts-installer-2.6-1.noarch.rpm"
MSTT_RPM_SHA256="55d7f3a86533225634ff3ea2384b4356d9665a29cc7eeacff16602a1714afbb4"
curl -fsSL -o "$MSTT_RPM" \
  "https://downloads.sourceforge.net/project/mscorefonts2/rpms/msttcore-fonts-installer-2.6-1.noarch.rpm"
echo "${MSTT_RPM_SHA256}  ${MSTT_RPM}" | sha256sum -c -
dnf5 install -y cabextract curl fontconfig xorg-x11-font-utils
# The 2013 package lacks header digests/signatures that Fedora's rpm
# verifies by default; we verified it with sha256sum above, so skip them.
rpm -Uvh --nodigest --nosignature "$MSTT_RPM"
test -s /usr/share/fonts/msttcore/trebuc.ttf
rm -f "$MSTT_RPM"

# Codium
dnf5 install -y \
  --enablerepo=vscodium \
    codium

# Gparted
dnf5 install -y \
  gparted

# Gnome Initial Setup
dnf5 install -y \
  gnome-initial-setup
