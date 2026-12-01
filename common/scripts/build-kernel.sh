#!/bin/bash
# build-kernel.sh <device> — PHASE 1 (implemented later)
source "$(dirname "$0")/lib/common.sh"
load_device "${1:?usage: build-kernel.sh <device>}"
echo "TODO(phase 1): build kernel for $SOC/$CODENAME"
