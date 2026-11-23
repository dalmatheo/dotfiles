#!/bin/bash

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

until awww query &> /dev/null; do
    sleep 0.2
done

MONITORS=$(hyprctl monitors -j | jq -r '.[].name')
MONITOR_COUNT=$(echo "$MONITORS" | wc -l)

mapfile -t IMAGES < <(find -L "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.gif" \) | shuf -n "$MONITOR_COUNT")

[ ${#IMAGES[@]} -eq 0 ] && exit 1

i=0
for MON in $MONITORS; do
    IMG="${IMAGES[$((i % ${#IMAGES[@]}))]}"
    awww img -o "$MON" "$IMG" --transition-type fade --transition-duration 1
    ((i++))
done
