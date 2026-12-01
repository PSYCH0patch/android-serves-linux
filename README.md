# ASLinux — Android Serves Linux

Turn retired Android phones into **native Linux machines**.
No Android inside — not a chroot, not PRoot, not dual-boot:
the phone's last job is to **serve** pure GNU/Linux.

Starting with **Ubuntu Server** on the Xiaomi Poco M3 (`citrus`).

## Why
Every "Linux on Android" project keeps Android alive underneath
(Termux, chroot, PRoot, AVF). ASLinux removes Android entirely:
upstream mainline kernel + our own device tree + a real distro
rootfs, booted straight from the stock bootloader.

## Supported devices
| Device | SoC | Distro | Status | Milestone |
|---|---|---|---|---|
| Xiaomi Poco M3 (`citrus`) | SM6115 | Ubuntu 24.04 | in progress | firmware analysis done |

## Repository layout
- common/  — distro-agnostic build scripts & docs
- soc/     — shared SoC-level configs (one SoC, many phones)
- devices/ — per-phone configs, device trees, notes

## Legal
- Code: GPL-2.0 (see LICENSE)
- Proprietary firmware blobs are never committed.
- Warning: unlocking bootloaders and flashing custom boot images
  can brick your device. You are responsible for what you flash.
