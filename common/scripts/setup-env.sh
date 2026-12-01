#!/bin/bash
# one-shot toolchain setup for a new build machine (WSL / Linux desktop)
set -e
sudo apt update
sudo apt install -y gcc-aarch64-linux-gnu bc bison flex libssl-dev \
  libncurses-dev qemu-user-static debootstrap mkbootimg abootimg \
  android-sdk-libsparse-utils device-tree-compiler git p7zip-full \
  clang python3 curl
echo "toolchain ready; kernel=$(cat "$(dirname "$0")/../../config/kernel-version.lock")"
