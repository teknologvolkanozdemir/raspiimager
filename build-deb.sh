#!/bin/bash

PKG_DIR="debian"
rm -rf "$PKG_DIR"
mkdir -p "$PKG_DIR/DEBIAN"
mkdir -p "$PKG_DIR/usr/bin"
mkdir -p "$PKG_DIR/usr/share/applications"
mkdir -p "$PKG_DIR/usr/share/raspiimager/scripts"

cp bin/raspiimager "$PKG_DIR/usr/bin/raspiimager"
chmod 755 "$PKG_DIR/usr/bin/raspiimager"

cp scripts/write-image.sh "$PKG_DIR/usr/share/raspiimager/scripts/write-image.sh"
chmod 755 "$PKG_DIR/usr/share/raspiimager/scripts/write-image.sh"

cat << 'DESKTOP' > "$PKG_DIR/usr/share/applications/raspiimager.desktop"
[Desktop Entry]
Version=1.0
Type=Application
Name=RaspiImager
Comment=Raspberry Pi OS ve Debian tabanlı sistemler için erişilebilir imaj yazdırma aracı
Exec=/usr/bin/raspiimager
Icon=drive-removable-media
Terminal=false
Categories=System;Utility;
DESKTOP

cat << 'CONTROL' > "$PKG_DIR/DEBIAN/control"
Package: raspiimager
Version: 1.0.0
Section: utils
Priority: optional
Architecture: all
Depends: python3, python3-gi, gir1.2-gtk-3.0, xz-utils, parted, openssl, pkexec
Maintainer: Volkan Ozdemir <info@volkan-ozdemir.com.tr>
Description: Raspberry Pi OS ve Debian tabanli sistemler icin Orca ekran okuyucu uyumlu GTK3 isletim sistemi imaj yazdirma araci.
CONTROL

dpkg-deb --build "$PKG_DIR" raspiimager_1.0.0_all.deb
rm -rf "$PKG_DIR"
echo "Paket hazir: raspiimager_1.0.0_all.deb"
