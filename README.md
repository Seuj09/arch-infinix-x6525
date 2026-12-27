# Arch Linux ARM for Infinix Smart 8 (X6525 / Unisoc UMS9230)

Clean, standalone mainline Linux port for booting **Arch Linux ARM (`aarch64`)** via **UEFI (`edk2-sprd`) + GRUB2 ARM64** alongside stock Android on `slot_b`.

## Partition Layout (Dual-Boot with Android)
- **`boot_a` (`p36`):** `edk2-sprd` UEFI
- **`boot_b` (`p37`) + `userdata` (`p73`):** Untouched Android
- **`blackbox` (`p48`, 500 MiB FAT32 `EF00`):** EFI System Partition (`/EFI/BOOT/BOOTAA64.EFI`, `grub.cfg`, `/boot/Image`, `/boot/ums9230-infinix-x6525.dtb`)
- **`p74` (45.1 GiB `ext4`, label `archlinux`):** Arch Linux ARM rootfs

## Milestone 1 Scope (`v7.2-rc6-ums9230-0` + curated X6525 patches)
- **Display:** `drm-sprd` + TD4160-HX 720×1612 (60/90 Hz) + `simpledrm` fallback (`0x9e000000`)
- **Touchscreen:** OmniVision TCM SPI (`ovt-tcm-spi`)
- **Storage:** eMMC (`sdio3`, HS200) + microSD (`sdio0`)
- **Networking:** USB NCM/RNDIS gadget (`usb0` @ `172.16.42.1/24` with DHCP + SSH) + Unisoc SC23xx Wi-Fi (`sc23xx_wlan` + `sprd_wcn` with powersave/bgscan/MAC fixes) & Bluetooth (`btsprdsipc`)
- **GPU:** Arm Mali-G57 MC1 (`panfrost` + DVFS up to 650 MHz + thermal throttling)
- **Power:** SC2730 PMIC, fuel gauge, BQ2415x 1.5 A charger + OTG

## Sources & Credits
- Base mainline SoC tree: `codeberg.org/ums9230-mainline/linux` (`v7.2-rc6-ums9230-0`)
- Board DTS, drivers, and firmware reference: `Seuj09/pmos-infinix-x6525` & live stock X6525 DTB
- UEFI firmware: `Seuj09/edk2-sprd`
