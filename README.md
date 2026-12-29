# Arch Linux ARM for Infinix Smart 8 (X6525 / Unisoc UMS9230)

Mainline Linux (`v7.2-rc6-ums9230-0` + curated X6525 patches) running **Arch Linux ARM (`aarch64`) + KDE Plasma 6 Mobile**, booted via **`edk2-sprd` UEFI + `systemd-boot`** on `slot_a` alongside stock Android on `slot_b`.

## Hardware Status (Milestone 1 — Verified on Device)
- **Boot:** `edk2-sprd` (with `0x87500000` WCN DMA pool exposed) → Arch `systemd-bootaa64.efi` → EFI stub `Image` + `ums9230-infinix-x6525.dtb`
- **Display & Backlight:** 720×1612 TD4160-HX MIPI DSI (`sprd-drm` + `panel-td4160-hx`)
- **Touchscreen:** OmniVision TCM SPI (`ovt-tcm-spi` + `postmarketos/sprd/hdl_firmware_01.img`)
- **GPU:** Arm Mali-G57 MC1 (`0x9091`) via `panfrost` + Mesa (`GSK_RENDERER=ngl`, `KWIN_DRM_DEVICES` resolved to `sprd-drm`)
- **Wi-Fi & Bluetooth:** Unisoc SC23xx (`sprd_wcn`, `sc23xx_wlan_sipc`, `btsprdsipc`) with fallback MAC, `powersave=2`, `bgscan` clear
- **Audio:** Speakers, Headphones, Earpiece, Mic via `sprd_vbc_v4` + `sc2730` + `speaker-amp` (ALSA UCM2 + PipeWire 48 kHz + WirePlumber no-suspend)
- **Storage & Memory:** eMMC (`mmcblk0`), microSD (`mmcblk1`), 2.5 GiB `zstd` ZRAM swap
- **USB:** ConfigFS NCM/RNDIS gadget (`172.16.42.1/24` SSH) + `bq2415x` charger
- **Security:** `CONFIG_SECURITY_LANDLOCK=y` (native `pacman` 7.0 sandboxing)

## Boot Partition Layout (`slot_a` Dual-Boot)
- `boot_a` (`p36`): `edk2-sprd` UEFI (`Seuj09/edk2-sprd` ≥ `2854d1a`)
- `blackbox` (`p48`, FAT32 ESP): `/EFI/BOOT/BOOTAA64.EFI` (from Arch `/usr/lib/systemd/boot/efi/systemd-bootaa64.efi`), `/loader/loader.conf`, `/loader/entries/arch-x6525.conf`, `/boot/Image`, `/boot/ums9230-infinix-x6525.dtb`
- `p74` (`ext4`, `LABEL=archlinux`): Arch Linux ARM rootfs
- `boot_b` (`p37`) & `userdata` (`p73`): Untouched Android
