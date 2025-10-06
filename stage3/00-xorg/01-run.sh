#!/bin/bash -e

install -m 644 files/10-ds.conf "${ROOTFS_DIR}/etc/X11/xorg.conf.d/"
install -m 644 files/nodm	"${ROOTFS_DIR}/etc/default/"
