#!/bin/bash
# make-rootfs.sh <device> — PHASE 2 (implemented later)
source "$(dirname "$0")/lib/common.sh"
load_device "${1:?usage: make-rootfs.sh <device>}"
echo "TODO(phase 2): debootstrap $TARGET_DISTRO rootfs"
