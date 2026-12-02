#!/bin/bash
# pack-boot.sh — boot.img via AOSP mkbootimg (params from device.conf)
source "$(dirname "$0")/lib/common.sh"
DEV="${1:?device}"; load_device "$DEV"
OUT="${ASL_OUT:-/mnt/d/citrus-build/out}/citrus"
MB="$HOME/mkbootimg-upstream/mkbootimg.py"
RD="$HOME/mkbootimg-upstream/ramdisk-min.img"
mkdir -p /tmp/emptyrd && (cd /tmp/emptyrd && find . | cpio -o -H newc 2>/dev/null | gzip > "$RD")
python3 "$MB" --kernel "$OUT/Image.gz" --dtb "$OUT/$CODENAME.dtb" \
  --ramdisk "$RD" \
  --cmdline "console=ttyMSM0,115200n8 earlycon=msm_geni_serial,0x4a90000 root=PARTLABEL=userdata rootwait rw" \
  --base 0x00000000 --kernel_offset "$KERNEL_ADDR" --ramdisk_offset "$RAMDISK_ADDR" \
  --tags_offset "$TAGS_ADDR" --dtb_offset "$DTB_ADDR" \
  --pagesize "$PAGESIZE" --header_version "$BOOT_HEADER_VERSION" \
  --os_version "$OS_VERSION" --os_patch_level "$OS_PATCH_LEVEL" \
  --output "$OUT/boot-aslinux.img"
echo "BOOTIMG_OK -> $OUT/boot-aslinux.img"
