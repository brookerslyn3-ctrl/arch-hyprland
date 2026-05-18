#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  Wallpaper Picker (Rofi + matugen integration)               ║
# ║  Legacy picker - use SUPER+W for waypaper GUI instead        ║
# ╚══════════════════════════════════════════════════════════════╝

# === CONFIG ===
WALLPAPER_DIR="$HOME/Pictures/wallpapers"
SYMLINK_PATH="$HOME/.config/hypr/current_wallpaper"

cd "$WALLPAPER_DIR" || exit 1

# === handle spaces in names
IFS=$'\n'

# === ICON-PREVIEW SELECTION WITH ROFI, SORTED BY NEWEST ===
SELECTED_WALL=$(for a in $(ls -t *.jpg *.png *.gif *.jpeg 2>/dev/null); do echo -en "$a\0icon\x1f$a\n"; done | rofi -dmenu -p " Wallpaper")
[ -z "$SELECTED_WALL" ] && exit 1
SELECTED_PATH="$WALLPAPER_DIR/$SELECTED_WALL"

# === STOP WALLPAPER ENGINE IF RUNNING ===
pkill -f "linux-wallpaperengine" 2>/dev/null

# === ENSURE SWWW DAEMON IS RUNNING ===
if ! pgrep -x "swww-daemon" > /dev/null; then
    swww-daemon &
    sleep 1
fi

# === SET WALLPAPER VIA SWWW ===
swww img "$SELECTED_PATH" --transition-type grow --transition-duration 2 --transition-fps 60

# === GENERATE COLORS WITH MATUGEN ===
matugen image "$SELECTED_PATH"

# === CREATE SYMLINK ===
mkdir -p "$(dirname "$SYMLINK_PATH")"
ln -sf "$SELECTED_PATH" "$SYMLINK_PATH"

# === UPDATE WAYPAPER CONFIG ===
if [ -f "$HOME/.config/waypaper/config.ini" ]; then
    sed -i "s|^wallpaper = .*|wallpaper = $SELECTED_PATH|" "$HOME/.config/waypaper/config.ini"
fi

# === NOTIFY ===
notify-send -i "$HOME/.config/swaync/icons/picture.png" "Wallpaper" "Set to: $(basename "$SELECTED_PATH")"
