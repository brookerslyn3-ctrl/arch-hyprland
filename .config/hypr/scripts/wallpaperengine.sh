#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  Linux Wallpaper Engine Manager                              ║
# ║  Toggle/select animated wallpapers from Steam Workshop       ║
# ╚══════════════════════════════════════════════════════════════╝

# Configuration
STEAM_WP_DIR="${STEAM_WP_DIR:-$HOME/.steam/steam/steamapps/workshop/content/431960}"
WPE_BIN="linux-wallpaperengine"
WPE_FPS="${WPE_FPS:-30}"
WPE_OPTS="--silent --fps $WPE_FPS --no-fullscreen-pause"
SCRIPTS_DIR="$HOME/.config/hypr/scripts"
ROFI_CONFIG="$HOME/.config/rofi/config.rasi"

# Check for alternative Steam paths
if [ ! -d "$STEAM_WP_DIR" ]; then
    for path in \
        "$HOME/.local/share/Steam/steamapps/workshop/content/431960" \
        "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/workshop/content/431960" \
        "$HOME/snap/steam/common/.local/share/Steam/steamapps/workshop/content/431960"; do
        if [ -d "$path" ]; then
            STEAM_WP_DIR="$path"
            break
        fi
    done
fi

# Functions
stop_wallpaperengine() {
    pkill -f "$WPE_BIN" 2>/dev/null
    sleep 0.5
}

start_wallpaperengine() {
    local wp_id="$1"
    stop_wallpaperengine
    # Kill any existing static wallpaper daemon
    pkill -f "swww-daemon" 2>/dev/null
    pkill -f "hyprpaper" 2>/dev/null
    # Start wallpaper engine
    $WPE_BIN $WPE_OPTS --screen-root eDP-1 "$wp_id" &
    disown
    notify-send -i "$HOME/.config/swaync/icons/picture.png" "Wallpaper Engine" "Animated wallpaper activated"
}

toggle_wallpaperengine() {
    if pgrep -f "$WPE_BIN" > /dev/null; then
        stop_wallpaperengine
        # Restart static wallpaper
        waypaper --restore &
        notify-send -i "$HOME/.config/swaync/icons/picture.png" "Wallpaper Engine" "Stopped - static wallpaper restored"
    else
        select_wallpaper
    fi
}

get_wallpaper_name() {
    local dir="$1"
    local title=""
    # Try to read project.json for the title
    if [ -f "$dir/project.json" ]; then
        title=$(grep -oP '"title"\s*:\s*"\K[^"]+' "$dir/project.json" 2>/dev/null)
    fi
    if [ -z "$title" ]; then
        title=$(basename "$dir")
    fi
    echo "$title"
}

select_wallpaper() {
    if [ ! -d "$STEAM_WP_DIR" ]; then
        notify-send -u critical "Wallpaper Engine" "Steam Workshop directory not found!\nInstall Wallpaper Engine via Steam first."
        exit 1
    fi

    # Build list of available wallpapers
    local entries=""
    for wp_dir in "$STEAM_WP_DIR"/*/; do
        [ -d "$wp_dir" ] || continue
        local wp_id=$(basename "$wp_dir")
        local wp_name=$(get_wallpaper_name "$wp_dir")
        entries+="${wp_name} [${wp_id}]\n"
    done

    if [ -z "$entries" ]; then
        notify-send -u critical "Wallpaper Engine" "No wallpapers found in workshop directory"
        exit 1
    fi

    # Show selection menu
    local choice=$(echo -e "$entries" | rofi -dmenu -i -config "$ROFI_CONFIG" -p " Wallpaper Engine")
    [ -z "$choice" ] && exit 0

    # Extract ID from selection
    local selected_id=$(echo "$choice" | grep -oP '\[(\d+)\]' | tr -d '[]')
    [ -z "$selected_id" ] && exit 1

    start_wallpaperengine "$selected_id"
}

# Main execution
case "${1:-toggle}" in
    --toggle)   toggle_wallpaperengine ;;
    --select)   select_wallpaper ;;
    --stop)     stop_wallpaperengine; waypaper --restore & ;;
    --start)    start_wallpaperengine "${2}" ;;
    *)          toggle_wallpaperengine ;;
esac
