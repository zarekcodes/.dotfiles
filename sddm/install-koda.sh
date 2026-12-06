#!/bin/sh
# Installs the Koda config into SilentSDDM (AUR: sddm-silent-theme) and makes it active.
# Run with: sudo sh ~/.config/sddm/install-koda.sh
# Re-run after editing koda.conf. Package updates keep it: configs/koda.conf isn't
# owned by the package, and metadata.desktop is in the PKGBUILD's backup=().
set -e
theme=/usr/share/sddm/themes/silent
[ -d "$theme" ] || { echo "SilentSDDM not installed (paru -S sddm-silent-theme)"; exit 1; }
install -m 644 "$(dirname "$0")/koda.conf" "$theme/configs/koda.conf"
sed -i 's|^ConfigFile=.*|ConfigFile=configs/koda.conf|' "$theme/metadata.desktop"
echo "Koda config active. Preview: cd $theme && ./test.sh"
