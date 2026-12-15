#!/bin/bash

# 物理删除 video 目录，彻底断绝 Qt5 报错的可能
rm -rf feeds/video
rm -rf package/feeds/video

# ===== 需要编译的设备列表 =====
DEVICES=(
  "znxt_zn504xg-d"
)
# 暴力清理并强开设备
sed -i '/CONFIG_TARGET_DEVICE_airoha_an7581_DEVICE_/d' .config
for dev in "${DEVICES[@]}"; do
  echo "CONFIG_TARGET_DEVICE_airoha_an7581_DEVICE_${dev}=y" >> .config
done

echo "=== 脚本中强开的设备（defconfig前） ==="
grep '^CONFIG_TARGET_DEVICE_airoha_an7581_DEVICE_.*=y' .config || echo "无"

# 去掉无 USB / WiFi 硬件不需要的包，可以自行增加，每行一个包名。每行可以用#号注释掉，后面会将#开头行去掉。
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

# 过滤掉以 # 开头的行
REMOVE_PKGS=$(echo "$REMOVE_PKGS" | grep -v '^\s*#')
# 将要删除的包写入.config
for pkg in $REMOVE_PKGS; do
  sed -i -E "s/^(CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg})=y/# \1 is not set/" .config
done

# 要添加的包列表，可以自行增加，每行一个包名。每行可以用#号注释掉，后面会将#开头行去掉。
ADD_PKGS="kmod-bonding
ss
luci-app-iptv
luci-i18n-iptv-zh-cn
luci-app-adguardhome
luci-i18n-adguardhome-zh-cn
luci-app-filemanager
vlmcsd
luci-app-vlmcsd
luci-proto-wireguard
wireguard-tools
luci-app-ssr-plus
shadowsocks-rust-sslocal
kcptun-client
#luci-app-openclash
luci-app-ddns
luci-app-ttyd
luci-app-gecoosac"

# 过滤掉以 # 开头的行
ADD_PKGS=$(echo "$ADD_PKGS" | grep -v '^\s*#')
#将要添加的包写入.config
for pkg in $ADD_PKGS; do
  sed -i -E "/^# CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg} is not set$/d" .config
  sed -i -E "/^CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg}=[ym]$/d" .config
  echo "CONFIG_PACKAGE_${pkg}=y" >> .config
done
