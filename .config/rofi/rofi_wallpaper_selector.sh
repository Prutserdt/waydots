#!/usr/bin/env bash

set -u

WALLPAPER_DIRECTORY="$HOME/stack/Afbeeldingen/Wallpapers"

# Required commands
for command in find rofi hyprctl notify-send; do
    if ! command -v "$command" >/dev/null 2>&1; then
        echo "Missing command: $command" >&2
        exit 1
    fi
done

# Check wallpaper directory
if [[ ! -d "$WALLPAPER_DIRECTORY" ]]; then
    notify-send "Wallpaper error" \
        "Directory not found: $WALLPAPER_DIRECTORY"
    exit 1
fi

# Select a wallpaper
WALLPAPER="$(
    find "$WALLPAPER_DIRECTORY" -maxdepth 1 -type f \
        \( -iname '*.jpg' \
        -o -iname '*.jpeg' \
        -o -iname '*.png' \
        -o -iname '*.webp' \
        -o -iname '*.avif' \) \
        -print |
        sort |
        rofi -dmenu -i -p "Select Wallpaper"
)"

# Exit if no wallpaper was selected
if [[ -z "$WALLPAPER" ]]; then
    exit 0
fi

# Get monitor names
mapfile -t MONITORS < <(
    hyprctl monitors | awk '/^Monitor / { print $2 }'
)

if [[ "${#MONITORS[@]}" -eq 0 ]]; then
    notify-send "Wallpaper error" "No monitors found"
    exit 1
fi

# Apply the wallpaper to every monitor
FAILED=0

for MONITOR in "${MONITORS[@]}"; do
    echo "Applying wallpaper to $MONITOR"

    if ! hyprctl hyprpaper wallpaper "$MONITOR,$WALLPAPER"; then
        echo "Failed to apply wallpaper to $MONITOR"
        FAILED=1
    fi
done

# Use the notification daemon's default timeout
if [[ "$FAILED" -eq 0 ]]; then
    notify-send "Wallpaper changed" "$WALLPAPER"
else
    notify-send \
        "Wallpaper error" \
        "Failed to apply wallpaper to one or more monitors"
    exit 1
fi
