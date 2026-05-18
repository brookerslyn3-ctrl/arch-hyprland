# CachyOS/Arch Hyprland Rice (Lua Config - 0.55+)

A modern Hyprland rice using the **new Lua configuration API** (Hyprland 0.55+), optimized for **CachyOS** (also works on vanilla Arch and derivatives).

Integrated support for:

- **[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine)** - Run Steam Wallpaper Engine animated wallpapers on Linux
- **[waypaper](https://github.com/anufrievroman/waypaper)** - GUI wallpaper manager with backend flexibility
- **matugen** - Material You color generation from wallpapers

## Features

- Full Lua configuration (Hyprland 0.55+ — no more hyprlang)
- Material You dynamic theming via matugen
- Animated wallpaper support via linux-wallpaperengine
- GUI wallpaper picker via waypaper (swww backend)
- Legacy rofi wallpaper picker with auto color generation
- Modular config structure (separate Lua files for keybinds, animations, etc.)
- Blur, transparency, and rounded corners
- SwayNC notifications with blur
- Cava audio visualizer in waybar
- NVIDIA auto-detection (adds env vars on CachyOS)
- CachyOS default settings conflict handling

## CachyOS-Specific Notes

- Uses **paru** (CachyOS default AUR helper)
- Auto-detects CachyOS and offers to remove `cachyos-hyprland-settings` to avoid conflicts
- Leverages CachyOS optimized packages from the `cachyos` and `extra` repos
- NVIDIA GPU auto-detection with proper Wayland environment variables
- Benefits from CachyOS BORE/EEVDF kernel for better Wallpaper Engine frame pacing

## Requirements

- CachyOS or Arch Linux (or derivative)
- Hyprland 0.55+ (Lua support)
- Steam + Wallpaper Engine (optional, for animated wallpapers)

## Installation

```bash
git clone https://github.com/brookerslyn3-ctrl/arch-hyprland.git
cd arch-hyprland
chmod +x install.sh
./install.sh
```

### Install Options

```bash
./install.sh                   # Full interactive install
./install.sh --packages-only   # Install packages only
./install.sh --deploy-only     # Deploy configs only
./install.sh --cachyos-cleanup # Remove CachyOS default hyprland settings
./install.sh --help            # Show help
```

## Configuration Structure

```
~/.config/hypr/
├── hyprland.lua              # Main config (Lua — Hyprland 0.55+)
├── colors.lua                # Auto-generated colors (matugen)
├── hyprlock.conf             # Lock screen config
├── hypridle.conf             # Idle daemon config
├── configs/
│   ├── keybinds.lua          # All keybindings
│   ├── windowrules.lua       # Window/layer rules + tags
│   ├── looknfeel.lua         # General, decoration, blur
│   ├── animations.lua        # Bezier curves + animations
│   └── input.lua             # Input devices, gestures
└── scripts/
    ├── wallpaperengine.sh    # Wallpaper Engine manager (toggle/select)
    ├── wppicker.sh           # Rofi wallpaper picker + matugen
    ├── volume.sh             # Volume controls + notifications
    ├── brightness.sh         # Brightness controls
    ├── screenshot.sh         # Area screenshot (grim+slurp+clipboard)
    ├── wbrestart.sh          # Restart waybar + swaync
    └── ...
```

## Wallpaper Keybinds

| Key | Action |
|-----|--------|
| `SUPER + W` | Waypaper GUI (browse & set wallpapers with preview) |
| `SUPER + SHIFT + W` | Rofi picker (quick pick + auto matugen colors) |
| `SUPER + ALT + W` | Toggle linux-wallpaperengine (animated wallpapers) |

## Wallpaper Engine Setup

1. Install Steam: `sudo pacman -S steam`
2. Purchase & install [Wallpaper Engine](https://store.steampowered.com/app/431960/Wallpaper_Engine/) on Steam
3. Subscribe to wallpapers in the Steam Workshop
4. Install the engine: `paru -S linux-wallpaperengine-git`
5. Press `SUPER + ALT + W` to browse and activate animated wallpapers

The script auto-detects your Steam workshop directory in these locations:
- `~/.steam/steam/steamapps/workshop/content/431960`
- `~/.local/share/Steam/steamapps/workshop/content/431960`
- `~/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/workshop/content/431960`

## Waypaper Configuration

Located at `~/.config/waypaper/config.ini`:
- **Backend:** `swww` (smooth transitions)
- **Post-command:** `matugen image $wallpaper` (auto Material You color generation)
- **Folder:** `~/Pictures/wallpapers`

Waypaper also supports `linux-wallpaperengine` as a backend for animated wallpapers.

## Credits

- [Hyprland](https://hypr.land) - Wayland compositor
- [CachyOS](https://cachyos.org) - Performance-optimized Arch derivative
- [linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine) - Animated wallpapers
- [waypaper](https://github.com/anufrievroman/waypaper) - GUI wallpaper manager
- [matugen](https://github.com/InioX/matugen) - Material You color generation
- [JaKooLit](https://github.com/JaKooLit) - Script inspiration
