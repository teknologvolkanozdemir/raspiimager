#!/bin/bash

DIRECTORY="$(dirname "$(dirname "$( cd "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )")")"
if [ -f "${DIRECTORY}/api" ]; then
    source "${DIRECTORY}/api"
fi

echo "RaspiImager sistemden kaldırılıyor..."

sudo DEBIAN_FRONTEND=noninteractive apt-get purge -y raspiimager || exit 1
sudo DEBIAN_FRONTEND=noninteractive apt-get autoremove -y
rm -rf ~/.cache/raspiimager

echo "RaspiImager ve önbellek dosyaları başarıyla kaldırıldı."
