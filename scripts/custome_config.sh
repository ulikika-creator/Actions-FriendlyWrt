#!/bin/bash
set -e

# Existing FriendlyWrt build-time options.
sed -i -e '/CONFIG_MAKE_TOOLCHAIN=y/d' configs/rockchip/01-nanopi
sed -i -e 's/CONFIG_IB=y/# CONFIG_IB is not set/g' configs/rockchip/01-nanopi
sed -i -e 's/CONFIG_SDK=y/# CONFIG_SDK is not set/g' configs/rockchip/01-nanopi

CONFIG_FILE="configs/rockchip/01-nanopi"

# Disable optional applications/services not required by the R5C lean router.
# Core networking, LuCI, dnsmasq-full, IPv6 and SQM are intentionally retained.
DISABLE_PACKAGES=(
  adblock
  aria2
  aria2-openssl
  luci-app-adblock
  luci-app-aria2
  collectd
  collectd-mod-cpu
  collectd-mod-cpufreq
  collectd-mod-df
  collectd-mod-interface
  collectd-mod-iwinfo
  collectd-mod-load
  collectd-mod-memory
  collectd-mod-network
  collectd-mod-rrdtool
  collectd-mod-thermal
  collectd-mod-uptime
  collectd-mod-wireless
  btrfs-progs
  kmod-fs-btrfs
  coremark
  ddns-scripts
  luci-app-ddns
  hd-idle
  luci-app-hd-idle
  minidlna
  luci-app-minidlna
  nlbwmon
  luci-app-nlbwmon
  samba4-libs
  samba4-server
  luci-app-samba4
  smartdns
  luci-app-smartdns
  luci-app-statistics
  rrdtool1
  ttyd
  luci-app-ttyd
  miniupnpd
  miniupnpd-nftables
  luci-app-upnp
  vsftpd
  wsdd2
  git
  strace
  vim-full
  vim-runtime
  luci-theme-material
  luci-theme-openwrt-2020
  luci-proto-3g
  luci-proto-qmi
  qmi-utils
  uqmi
  umbim
  wwan
  usb-modeswitch-official
)

for pkg in "${DISABLE_PACKAGES[@]}"; do
  if grep -q "^CONFIG_PACKAGE_${pkg}=y$" "$CONFIG_FILE"; then
    sed -i "s|^CONFIG_PACKAGE_${pkg}=y$|# CONFIG_PACKAGE_${pkg} is not set|" "$CONFIG_FILE"
  fi
done

# Explicit USB mass-storage and common filesystem support.
# block-mount is already selected by the upstream profile.
USB_PACKAGES=(
  kmod-usb-storage
  kmod-usb-storage-uas
  kmod-fs-ext4
  kmod-fs-vfat
  e2fsprogs
  dosfstools
)

for pkg in "${USB_PACKAGES[@]}"; do
  if ! grep -q "^CONFIG_PACKAGE_${pkg}=y$" "$CONFIG_FILE"; then
    sed -i "/^# CONFIG_PACKAGE_${pkg} is not set$/d" "$CONFIG_FILE"
    echo "CONFIG_PACKAGE_${pkg}=y" >> "$CONFIG_FILE"
  fi
done

echo "R5C lean package configuration applied."
