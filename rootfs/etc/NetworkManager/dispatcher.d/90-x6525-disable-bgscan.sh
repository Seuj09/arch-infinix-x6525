#!/bin/sh
# Clear wpa_supplicant bgscan on wlan0 up (SC23xx firmware rejects cmd 11 bgscan)
if [ "$1" = "wlan0" ] && [ "$2" = "up" ]; then
    for net in $(busctl tree fi.w1.wpa_supplicant1 2>/dev/null | grep -Eo '/fi/w1/wpa_supplicant1/Interfaces/.+/Networks/[0-9]+'); do
        busctl call --system fi.w1.wpa_supplicant1 "$net" \
            org.freedesktop.DBus.Properties Set ssv \
            fi.w1.wpa_supplicant1.Network Properties 'a{sv}' 1 bgscan s "" 2>/dev/null || true
    done
fi
