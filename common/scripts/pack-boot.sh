#!/bin/bash
# pack-boot.sh <device> — PHASE 3 (implemented later)
source "$(dirname "$0")/lib/common.sh"
load_device "${1:?usage: pack-boot.sh <device>}"
echo "TODO(phase 3): mkbootimg hdr v$BOOT_HEADER_VERSION page $PAGESIZE dtb@$DTB_ADDR"
