#!/bin/bash
# 去掉无 USB / WiFi 硬件不需要的包（保留 kmod-fs-ext4 和 luci-app-iptv）
PKGS="kmod-usb3
kmod-usb-storage
kmod-usb-storage-uas
kmod-usb-ledtrig-usbport
kmod-mt7915e
kmod-mt7916-firmware
wpad-openssl
znxt-zn515-mt7916-eeprom
kmod-fs-exfat
kmod-fs-vfat"

for pkg in $PKGS; do
  sed -i -E "s/^(CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg})=y/# \1 is not set/" .config
done
