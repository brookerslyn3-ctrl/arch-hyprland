#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  Screenshot (area selection with grim + slurp)               ║
# ╚══════════════════════════════════════════════════════════════╝

SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SCREENSHOT_DIR"

FILENAME="$SCREENSHOT_DIR/screenshot_$(date +%Y%m%d_%H%M%S).png"

grim -g "$(slurp)" "$FILENAME" && {
    wl-copy < "$FILENAME"
    notify-send -i "$FILENAME" "Screenshot" "Saved and copied to clipboard"
}
