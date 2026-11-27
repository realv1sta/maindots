#!/usr/bin/env bash

# Find mounted removable or external drives under /run/media or /media
mount_point=$(lsblk -rn -o MOUNTPOINT,RM,TRAN | awk '$1 ~ /^\/(run\/)?media\// && ($2 == "1" || $3 == "usb") {print $1; exit}')

if [ "$1" = "open" ]; then
    if [ -n "$mount_point" ]; then
        dolphin "$mount_point" &
    else
        dolphin /run/media/"$USER" 2>/dev/null || dolphin &
    fi
    exit 0
fi

if [ -n "$mount_point" ]; then
    name=$(basename "$mount_point")
    printf '{"text":"󱊞 %s","tooltip":"Mounted at %s — Click to open in Dolphin","class":"connected"}\n' "$name" "$mount_point"
else
    printf '{"text":"󱊟","tooltip":"No removable drive detected — Click to open Dolphin","class":"empty"}\n'
fi
