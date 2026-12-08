#!/bin/bash

set -eu

CONFIG_DIR="configs/rockchip"
CONFIG="${CONFIG_DIR}/01-nanopi"
LANG_CONFIG="${CONFIG_DIR}/02-luci_lang"

for file in "$CONFIG" "$LANG_CONFIG"; do
	if [ ! -f "$file" ]; then
		echo "Missing FriendlyWrt config fragment: $file" >&2
		exit 1
	fi
done

sed -i -e '/^CONFIG_MAKE_TOOLCHAIN=y$/d' \
	-e '/^CONFIG_ALL_NONSHARED=y$/d' \
	-e 's/^CONFIG_IB=y$/# CONFIG_IB is not set/' \
	-e 's/^CONFIG_SDK=y$/# CONFIG_SDK is not set/' "$CONFIG"

# Keep the vendor build's ALL_KMODS selection for broad filesystem-module coverage.
sed -i -E '/^CONFIG_LUCI_LANG_(en|es)=y$/!d' "$LANG_CONFIG"

cat > "${CONFIG_DIR}/99-lite" <<'EOF'
CONFIG_TARGET_rockchip_armv8_DEVICE_friendlyarm_nanopi-r5c=y
# CONFIG_TARGET_rockchip_armv8_DEVICE_friendlyarm_nanopi-r2s is not set
CONFIG_PACKAGE_dropbear=y
CONFIG_PACKAGE_luci-theme-bootstrap=y
CONFIG_PACKAGE_parted=y
CONFIG_PACKAGE_resize2fs=y
CONFIG_PACKAGE_tune2fs=y
CONFIG_PACKAGE_sfdisk=y
CONFIG_PACKAGE_blkid=y
CONFIG_PACKAGE_e2fsprogs=y
CONFIG_PACKAGE_btrfs-progs=y
CONFIG_PACKAGE_dosfstools=y
CONFIG_PACKAGE_f2fs-tools=y

# CONFIG_PACKAGE_aria2 is not set
# CONFIG_PACKAGE_aria2-openssl is not set
# CONFIG_PACKAGE_luci-app-aria2 is not set
# CONFIG_PACKAGE_minidlna is not set
# CONFIG_PACKAGE_luci-app-minidlna is not set
# CONFIG_PACKAGE_miniupnpd is not set
# CONFIG_PACKAGE_miniupnpd-nftables is not set
# CONFIG_PACKAGE_luci-app-upnp is not set
# CONFIG_PACKAGE_ddns-scripts is not set
# CONFIG_PACKAGE_ddns-scripts-services is not set
# CONFIG_PACKAGE_luci-app-ddns is not set
# CONFIG_PACKAGE_coremark is not set
# CONFIG_PACKAGE_iperf is not set
# CONFIG_PACKAGE_iperf3 is not set
# CONFIG_PACKAGE_strace is not set
# CONFIG_PACKAGE_git is not set
# CONFIG_PACKAGE_git-http is not set
# CONFIG_PACKAGE_vim-full is not set
# CONFIG_PACKAGE_vim-runtime is not set
# CONFIG_PACKAGE_comgt is not set
# CONFIG_PACKAGE_chat is not set
# CONFIG_PACKAGE_luci-proto-3g is not set
# CONFIG_PACKAGE_luci-proto-qmi is not set
# CONFIG_PACKAGE_kmod-usb-net-cdc-mbim is not set
# CONFIG_PACKAGE_kmod-usb-net-qmi-wwan is not set
# CONFIG_PACKAGE_kmod-usb-wdm is not set
# CONFIG_PACKAGE_libmbim is not set
# CONFIG_PACKAGE_libqmi is not set
# CONFIG_PACKAGE_libqrtr-glib is not set
# CONFIG_PACKAGE_qmi-utils is not set
# CONFIG_PACKAGE_umbim is not set
# CONFIG_PACKAGE_uqmi is not set
# CONFIG_PACKAGE_usb-modeswitch-official is not set
# CONFIG_PACKAGE_wwan is not set
# CONFIG_PACKAGE_kmod-rtw88-8822ce is not set
# CONFIG_PACKAGE_rtl8822ce-firmware is not set
# CONFIG_PACKAGE_wpad-basic-mbedtls is not set
# CONFIG_PACKAGE_hostapd-common is not set
# CONFIG_PACKAGE_hostapd-openssl is not set
# CONFIG_PACKAGE_wpa-supplicant-openssl is not set
# CONFIG_PACKAGE_wifi-scripts is not set
# CONFIG_PACKAGE_wireless-regdb is not set
# CONFIG_PACKAGE_iw is not set
# CONFIG_PACKAGE_brcmfmac-firmware-usb is not set
# CONFIG_PACKAGE_iwlwifi-firmware-ax200 is not set
# CONFIG_PACKAGE_iwlwifi-firmware-ax210 is not set
# CONFIG_PACKAGE_rtl8822be-firmware is not set
# CONFIG_PACKAGE_rtl8822ce-firmware is not set
# CONFIG_PACKAGE_mt76x2-firmware is not set
# CONFIG_PACKAGE_mt792x-firmware is not set
# CONFIG_PACKAGE_luci-theme-argon is not set
# CONFIG_PACKAGE_luci-theme-material is not set
# CONFIG_PACKAGE_luci-theme-openwrt-2020 is not set
EOF
