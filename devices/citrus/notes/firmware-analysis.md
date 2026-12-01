# citrus stock firmware analysis (V14.0.2.0.SJFMIXM, MIUI 14, Android 12)

## Hardware map (from boot.img dtb + dtbo.img overlays + vendor.img)
- SoC: Qualcomm SM6115 (bengal), GPU Adreno 610
- Storage: UFS (qcom,ufshc + ufs-phy-qmp-v3-660)
- WiFi: qca,wcn3990 -> mainline ath10k-snoc
- Bluetooth: WCN3990 -> mainline hci_qca (BT ROM)
- Panel: nt36672a tianma/truly FHD+ 1080x2340, DSI 14nm PHY
- Touch: Novatek NVT-ts (primary), FocalTech FTS (alt)
- Audio: bolero + wcd937x + rouleur (28 vendor .ko, downstream only)
- Charging: SMB5 + QG + PM8008 (not mainlined)
- Serial console: ttyMSM0

## boot.img parameters (measured)
header v2 | page 4096 | kernel 15198040 B | dtb 4431059 B @ 0x01f00000
os 11.0.0 | patch 2023-03

## Kit on disk (not in repo)
/mnt/d/citrus-build/citrus-kit : boot.img dtbo.img BTFM.bin NON-HLOS.bin
dspso.bin fw/ modules/(31 .ko) dtb/
