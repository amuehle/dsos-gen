#!/bin/bash -e

install -m 644 files/pikiosk.list "${ROOTFS_DIR}/etc/apt/sources.list.d/"
sed -i "s/RELEASE/${RELEASE}/g"   "${ROOTFS_DIR}/etc/apt/sources.list.d/pikiosk.list"
install -m 755 files/20-pikiosk	  "${ROOTFS_DIR}/etc/update-motd.d/"

on_chroot <<- \EOF
	apt update
EOF