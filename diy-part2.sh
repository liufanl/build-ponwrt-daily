#!/bin/bash
# 只编译 znxt_zn504xg-d，关闭其他 an7581 设备
sed -i -E 's/^CONFIG_TARGET_DEVICE_airoha_an7581_DEVICE_.*=y/# & is not set/' .config
sed -i -E 's/^# CONFIG_TARGET_DEVICE_airoha_an7581_DEVICE_znxt_zn504xg-d is not set$/CONFIG_TARGET_DEVICE_airoha_an7581_DEVICE_znxt_zn504xg-d=y/' .config

# 去掉无 USB / WiFi 硬件不需要的包（保留 kmod-fs-ext4 和 luci-app-iptv）
REMOVE_PKGS="kmod-usb3
kmod-usb-storage
kmod-usb-storage-uas
kmod-usb-ledtrig-usbport
kmod-mt7915e
kmod-mt7916-firmware
wpad-openssl
znxt-zn515-mt7916-eeprom
kmod-fs-exfat
kmod-fs-vfat"

for pkg in $REMOVE_PKGS; do
  sed -i -E "s/^(CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg})=y/# \1 is not set/" .config
done


# 要添加的包列表（按需增删，一行一个）
ADD_PKGS="luci-app-iptv
luci-i18n-iptv-zh-cn
luci-app-adguardhome
luci-i18n-adguardhome-zh-cn
luci-app-filemanager
vlmcsd
luci-app-vlmcsd
luci-proto-wireguard
wireguard-tools
luci-app-openclash
luci-app-ssr-plus
luci-app-ddns
luci-app-ttyd
luci-app-gecoosac"

for pkg in $ADD_PKGS; do
  # 先删掉可能存在的 is not set 行，避免冲突
  sed -i -E "/^# CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg} is not set$/d" .config
  # 如果已有 =y 或 =m 的行，先删掉，统一重新追加
  sed -i -E "/^CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg}=[ym]$/d" .config
  # 追加为 =y
  echo "CONFIG_PACKAGE_${pkg}=y" >> .config
done
