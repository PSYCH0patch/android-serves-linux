#!/bin/bash
# pack-rootfs.sh — ext4 image from configured rootfs dir
set -e
SRC="${1:-/home/konter/rootfs-work/ubuntu-rootfs}"
OUT="${ASL_OUT:-/mnt/d/citrus-build/out}/citrus/rootfs.img"
SIZE=$(( $(sudo du -sm "$SRC" | cut -f1) + 300 ))
dd if=/dev/zero of="$OUT" bs=1M count=$SIZE status=progress
mkfs.ext4 -F -L ASLROOT "$OUT"
mkdir -p /mnt/imgmount
mount -o loop "$OUT" /mnt/imgmount
cp -a "$SRC"/. /mnt/imgmount/
sync; umount /mnt/imgmount
echo "ROOTFS_IMG_OK -> $OUT"
