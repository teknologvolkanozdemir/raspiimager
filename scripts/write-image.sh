#!/bin/bash
set -e

IMAGE_PATH="$1"
TARGET_DISK="$2"
CUSTOM_ENABLED="$3"
CFG_HOSTNAME="$4"
CFG_USER="$5"
CFG_PASS="$6"
CFG_SSH="$7"
CFG_SSID="$8"
CFG_WPASS="$9"

if [ -z "$IMAGE_PATH" ] || [ -z "$TARGET_DISK" ]; then
    echo "Eksik parametre."
    exit 1
fi

echo "Hedef disk bölümleri ayrılıyor..."
for PART in "${TARGET_DISK}"*; do
    if [ "$PART" != "$TARGET_DISK" ]; then
        umount "$PART" >/dev/null 2>&1 || true
    fi
done

echo "İmaj diske yazılıyor, lütfen bekleyin..."
if [[ "$IMAGE_PATH" == *.xz ]]; then
    xz -dc "$IMAGE_PATH" | dd of="$TARGET_DISK" bs=4M conv=fsync status=none
else
    dd if="$IMAGE_PATH" of="$TARGET_DISK" bs=4M conv=fsync status=none
fi

sync
partprobe "$TARGET_DISK" >/dev/null 2>&1 || true
sleep 2

if [ "$CUSTOM_ENABLED" = "1" ]; then
    echo "İlk açılış yapılandırması uygulanıyor..."
    BOOT_PART="${TARGET_DISK}1"
    if [ ! -b "$BOOT_PART" ]; then
        BOOT_PART="${TARGET_DISK}p1"
    fi

    MOUNT_DIR=$(mktemp -d)
    mount "$BOOT_PART" "$MOUNT_DIR"

    PASS_HASH=$(openssl passwd -6 "$CFG_PASS")
    echo "${CFG_USER}:${PASS_HASH}" > "$MOUNT_DIR/userconf.txt"

    if [ "$CFG_SSH" = "1" ]; then
        touch "$MOUNT_DIR/ssh"
    fi

    cat << FIRSTRUN > "$MOUNT_DIR/firstrun.sh"
#!/bin/bash
set +e
if [ -n "$CFG_HOSTNAME" ]; then
    hostnamectl set-hostname "$CFG_HOSTNAME" >/dev/null 2>&1 || echo "$CFG_HOSTNAME" > /etc/hostname
    sed -i "s/127.0.1.1.*/127.0.1.1\t$CFG_HOSTNAME/g" /etc/hosts
fi
if [ -n "$CFG_SSID" ]; then
    raspi-config nonint do_wifi_country TR >/dev/null 2>&1 || true
    nmcli device wifi connect "$CFG_SSID" password "$CFG_WPASS" >/dev/null 2>&1 || true
fi
rm -f /boot/firstrun.sh /boot/firmware/firstrun.sh
sed -i 's| systemd.run=[^ ]*||g; s| systemd.run_success_action=[^ ]*||g; s| systemd.unit=kernel-command-line.target||g' /boot/cmdline.txt /boot/firmware/cmdline.txt 2>/dev/null || true
exit 0
FIRSTRUN
    chmod 755 "$MOUNT_DIR/firstrun.sh"

    if [ -f "$MOUNT_DIR/cmdline.txt" ]; then
        if ! grep -q "firstrun.sh" "$MOUNT_DIR/cmdline.txt"; then
            sed -i 's|$| systemd.run=/boot/firstrun.sh systemd.run_success_action=reboot systemd.unit=kernel-command-line.target|' "$MOUNT_DIR/cmdline.txt"
        fi
    fi

    sync
    umount "$MOUNT_DIR"
    rmdir "$MOUNT_DIR"
fi

echo "İşlem tamamlandı."
exit 0
