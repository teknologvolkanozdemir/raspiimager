#!/bin/bash

DIRECTORY="$(dirname "$(dirname "$( cd "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )")")"
if [ -f "${DIRECTORY}/api" ]; then
    source "${DIRECTORY}/api"
fi

echo "RaspiImager bağımlılıkları ve kurulum paketi indiriliyor..."

TMP_DEB="/tmp/raspiimager_1.0.0_all.deb"

sudo apt-get update || exit 1
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y python3 python3-gi gir1.2-gtk-3.0 xz-utils parted openssl pkexec wget || exit 1

wget -O "$TMP_DEB" "https://github.com/teknologvolkanozdemir/raspiimager/releases/download/v1.0.0/raspiimager_1.0.0_all.deb" || exit 1

sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "$TMP_DEB" || exit 1
rm -f "$TMP_DEB"

echo "RaspiImager kurulumu başarıyla tamamlandı."
