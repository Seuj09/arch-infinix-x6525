#!/bin/sh
set -e
[ -b /dev/zram0 ] && swapon --show=NAME 2>/dev/null | grep -q zram0 && exit 0
modprobe zram num_devices=1
echo zstd > /sys/block/zram0/comp_algorithm
echo 2684354560 > /sys/block/zram0/disksize
mkswap -L zram0 /dev/zram0
swapon -p 100 /dev/zram0
