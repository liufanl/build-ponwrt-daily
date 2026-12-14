#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default
# 删除自带源里的 video 包，防止 Qt5 死循环报错
sed -i '/src-git video/d' feeds.conf.default

# Add a feed source
# 把下面的源放到最前面，可以覆盖默认源的包
#sed -i '1i src-git usefull_adguardhome https://github.com/JaneCCP/luci-app-adguardhome' feeds.conf.default
# 把下面的源放到最后面
echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
echo 'src-git gecoosac https://github.com/laipeng668/luci-app-gecoosac' >>feeds.conf.default
#echo 'src-git luci-app-adguardhome https://github.com/terrytyc/luci-app-adguardhome' >>feeds.conf.default
