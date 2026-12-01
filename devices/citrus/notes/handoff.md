# Handoff — 2026-12-01

## Done
- phase0: repo + kernel clone (linux-6.12.y depth1)
- phase1: citrus DTS valid (sm6115-xiaomi-citrus.dtb 62K built)
- ROOT CAUSE: qcom_defconfig (6.12) lacks ARCH_QCOM -> inject first;
  base arm64 defconfig required (NET/SCSI deps); symbol renamed SERIAL_QCOM_GENI
- WiFi stack = modules (=m, upstream design); boot-critical all =y
  (UFS_QCOM, SERIAL_QCOM_GENI, USB_F_NCM, EXT4)
- verified resolved .config: devices/citrus/config/verified.config

## Resume on new machine (do NOT redo diagnosis)
1. bash common/scripts/setup-env.sh
2. git clone --depth 1 --branch linux-6.12.y \
   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git kernel-src
3. cp devices/citrus/config/verified.config kernel-src/.config
4. cd kernel-src && export ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- \
   && make olddefconfig && make -j$(nproc) Image.gz modules
5. cp arch/arm64/boot/Image.gz /mnt/d/citrus-build/out/citrus/Image.gz
   find . -name "*.ko" | while read k; do cp "$k" /mnt/d/citrus-build/out/citrus/; done
6. verify: grep -E "ufs_qcom|qcom_geni" System.map
7. next: PHASE 2 rootfs (debootstrap ubuntu-24.04 arm64)

## Not in repo (copy D:\citrus-build manually)
citrus-kit (proprietary blobs) + out/ artifacts
