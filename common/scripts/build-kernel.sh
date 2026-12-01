#!/bin/bash
# build-kernel.sh <device> — build upstream kernel for ASLinux device
# base: kernel.org qcom_defconfig + SoC fragment + device fragment
source "$(dirname "$0")/lib/common.sh"
DEV="${1:?usage: build-kernel.sh <device>}"
load_device "$DEV"

KSRC="${ASL_KSRC:-$HOME/kernel-src}"
OUT="${ASL_OUT:-/mnt/d/citrus-build/out}/$CODENAME"
JOBS="$(nproc)"
[ -d "$KSRC/arch/arm64/boot/dts/qcom" ] || die "kernel source not at $KSRC"
mkdir -p "$OUT"
cd "$KSRC"

export ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu-
scripts/kconfig/merge_config.sh -m -O . \
  arch/arm64/configs/qcom_defconfig \
  <(echo "CONFIG_ARCH_QCOM=y") \
  "$REPO_ROOT/soc/$SOC/kernel.config" \
  "$REPO_ROOT/devices/$DEV/config/$CODENAME.config" || die "config merge failed"
make olddefconfig

make -j"$JOBS" Image.gz dtbs modules || die "build failed"

cp arch/arm64/boot/Image.gz "$OUT/Image.gz"
cp "arch/arm64/boot/dts/qcom/${CODENAME}.dtb" "$OUT/$CODENAME.dtb" 2>/dev/null \
  || cp arch/arm64/boot/dts/qcom/sm6115-xiaomi-citrus.dtb "$OUT/$CODENAME.dtb"
find . -path ./Documentation -prune -o -name "*.ko" -print | while read -r ko; do cp "$ko" "$OUT/"; done
echo "BUILD_OK -> $OUT"; ls -lh "$OUT"
