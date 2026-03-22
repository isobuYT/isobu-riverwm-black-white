#!/bin/bash
WALLPAPER_DIR="/home/isobu/wallpapers"
if ! pgrep -x swww-daemon > /dev/null; then
    swww-daemon &
    sleep 1  
fi

while true; do
    find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) | shuf -n1 | xargs swww img --transition-type fade --transition-duration 2
    sleep 300
done
