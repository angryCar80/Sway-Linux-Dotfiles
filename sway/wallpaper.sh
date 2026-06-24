#!/bin/bash
WALLPAPERS_DIR="$HOME/Pictures/wallpapers"
CACHE_FILE="/tmp/current_wallpaper"
TARGET_DISPLAY=${1:-$(swww query | head -1 | awk '{print $1}' | tr -d ':')}

if [ ! -d "$WALLPAPERS_DIR" ]; then
    notify-send "No wallpapers directory"
    exit 1
fi

# Pick a random wallpaper different from current
current=$(cat "$CACHE_FILE" 2>/dev/null || echo "")
wallpaper=$(find "$WALLPAPERS_DIR" -type f \( -name '*.jpg' -o -name '*.jpeg' -o -name '*.png' -o -name '*.gif' \) | shuf | head -1)

while [ "$wallpaper" = "$current" ] && [ "$(find "$WALLPAPERS_DIR" -type f | wc -l)" -gt 1 ]; do
    wallpaper=$(find "$WALLPAPERS_DIR" -type f \( -name '*.jpg' -o -name '*.jpeg' -o -name '*.png' -o -name '*.gif' \) | shuf | head -1)
done

[ -z "$wallpaper" ] && notify-send "No wallpapers found" && exit 1

echo "$wallpaper" > "$CACHE_FILE"
swww img "$wallpaper" --transition-type random --transition-duration 2
