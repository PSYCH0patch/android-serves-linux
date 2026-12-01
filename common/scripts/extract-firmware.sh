#!/bin/bash
# extract-firmware.sh <device> <extracted-stock-rom-dir>
# Extracts proprietary blobs from USER-PROVIDED stock firmware.
# This repo never stores or downloads proprietary blobs. (PHASE 2: full auto)
source "$(dirname "$0")/lib/common.sh"
DEV="${1:?usage: extract-firmware.sh <device> <romdir>}"; ROM="${2:-}"
load_device "$DEV"
KIT="${ASL_KIT:-/mnt/d/citrus-build/citrus-kit}"
echo "manifest: devices/$DEV/firmware.manifest"
echo "kit dir : $KIT (blobs for citrus already placed manually — OK)"
