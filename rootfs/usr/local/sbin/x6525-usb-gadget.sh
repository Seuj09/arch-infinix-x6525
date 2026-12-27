#!/bin/sh
# Configure USB Ethernet gadget (NCM on Linux/macOS/Win11) on UMS9230 MUSB UDC
# so SSH (172.16.42.1) works immediately on first boot.
set -e

G=/sys/kernel/config/usb_gadget/x6525
[ -d "$G" ] && exit 0

mountpoint -q /sys/kernel/config || mount -t configfs none /sys/kernel/config

# Wait briefly for UDC to register
UDC=""
for i in 1 2 3 4 5 6 7 8 9 10; do
    UDC=$(ls /sys/class/udc 2>/dev/null | head -n1 || true)
    [ -n "$UDC" ] && break
    sleep 1
done
[ -n "$UDC" ] || { echo "x6525-usb-gadget: no UDC found" >&2; exit 0; }

mkdir -p "$G"
echo 0x1d6b > "$G/idVendor"
echo 0x0104 > "$G/idProduct"
echo 0x0100 > "$G/bcdDevice"
echo 0x0200 > "$G/bcdUSB"

mkdir -p "$G/strings/0x409"
echo "X6525-ARCH-001"     > "$G/strings/0x409/serialnumber"
echo "Infinix X6525"      > "$G/strings/0x409/manufacturer"
echo "Arch Linux ARM USB" > "$G/strings/0x409/product"

mkdir -p "$G/configs/c.1/strings/0x409"
echo "NCM Network" > "$G/configs/c.1/strings/0x409/configuration"
echo 250           > "$G/configs/c.1/MaxPower"

# Prefer NCM (natively supported on Linux, ChromeOS/Crostini, macOS, Windows 11);
# fall back to RNDIS if NCM unavailable.
FUNC="ncm.usb0"
if ! mkdir -p "$G/functions/$FUNC" 2>/dev/null; then
    FUNC="rndis.usb0"
    mkdir -p "$G/functions/$FUNC"
fi
echo "02:65:25:00:00:01" > "$G/functions/$FUNC/dev_addr"
echo "02:65:25:00:00:02" > "$G/functions/$FUNC/host_addr"

ln -s "$G/functions/$FUNC" "$G/configs/c.1/"
echo "$UDC" > "$G/UDC"
echo "x6525-usb-gadget: bound $FUNC to $UDC"
