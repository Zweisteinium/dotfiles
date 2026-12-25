#!/bin/sh
# Print the Wi-Fi interface, preferring one in monitor mode (link type 803).
# Set WIFI_IFACE to pick one yourself when several adapters are present.

[ -n "$WIFI_IFACE" ] && echo "$WIFI_IFACE" && exit

first=
for dev in /sys/class/net/*; do
    [ -e "$dev/phy80211" ] || continue
    [ "$(cat "$dev/type")" = 803 ] && echo "${dev##*/}" && exit
    first=${first:-${dev##*/}}
done
[ -n "$first" ] && echo "$first" && exit
echo "No Wi-Fi interface found" >&2
exit 1
