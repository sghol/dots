#!/bin/sh
IFACE=wlan0
CACHE=/tmp/net_speed_cache

if [ ! -f "$CACHE" ]; then
    cat /proc/net/dev > "$CACHE"
    echo "0K↓ 0K↑"
    exit 0
fi

LINE=$(grep "$IFACE" /proc/net/dev)
PREV=$(grep "$IFACE" "$CACHE")
RX=$(echo "$LINE" | awk -F: '{print $2}' | awk '{print $1}')
TX=$(echo "$LINE" | awk -F: '{print $2}' | awk '{print $9}')
PRX=$(echo "$PREV" | awk -F: '{print $2}' | awk '{print $1}')
PTX=$(echo "$PREV" | awk -F: '{print $2}' | awk '{print $9}')

echo "$(((RX - PRX) / 1024))K↓ $(((TX - PTX) / 1024))K↑"
cat /proc/net/dev > "$CACHE"
