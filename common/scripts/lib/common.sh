#!/bin/bash
# shared helpers for all ASLinux build scripts
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
die() { echo "ERROR: $*" >&2; exit 1; }
load_device() {
  local d="$REPO_ROOT/devices/$1"
  [ -f "$d/device.conf" ] || die "unknown device '$1'"
  set -a; source "$d/device.conf"; set +a
  echo "device: $1 (SoC=$SOC, distro=$TARGET_DISTRO)"
}
