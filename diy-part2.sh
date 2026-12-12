#!/bin/bash
# 加入集客AC包源码
git clone --depth=1 https://github.com/lyin888/openwrt-gecoosac package/openwrt-gecoosac

# 👇 删除 video feed 防止 qt5 报错 👇
sed -i '/src-git video/d' feeds.conf.default
sed -i '/video/d' .config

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

# 去掉无 USB / WiFi 硬件不需要的包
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

# 要添加的包列表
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
luci-app-gecoosac
kcptun-client" # 补全了 ssr-plus 的依赖

for pkg in $ADD_PKGS; do
  sed -i -E "/^# CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg} is not set$/d" .config
  sed -i -E "/^CONFIG_(PACKAGE|MODULE_DEFAULT|DEFAULT)_${pkg}=[ym]$/d" .config
  echo "CONFIG_PACKAGE_${pkg}=y" >> .config
done
