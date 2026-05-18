# Arch Hyprland Rice (Lua Config - 0.55+)

A modern Hyprland rice using the **new Lua configuration API** (Hyprland 0.55+), with integrated support for:

- **[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine)** - Run Steam Wallpaper Engine animated wallpapers on Linux
- **[waypaper](https://github.com/anufrievroman/waypaper)** - GUI wallpaper manager with backend flexibility
- **matugen** - Material You color generation from wallpapers

## Features

- Full Lua configuration (no more hyprlang)
- Material You dynamic theming via matugen
- Animated wallpaper support via linux-wallpaperengine
- GUI wallpaper picker via waypaper
- Legacy rofi wallpaper picker with color generation
- Modular config structure (separate files for keybinds, animations, etc.)
- Blur, transparency, and rounded corners
- SwayNC notifications with blur
- Cava audio visualizer in waybar

## Requirements

- Arch Linux (or derivative)
- Hyprland 0.55+ (Lua support)
- Steam + Wallpaper Engine (optional, for animated wallpapers)

## Installation

```bash
git clone https://github.com/brookerslyn3-ctrl/arch-hyprland.git
cd arch-hyprland
./install.sh
```

### Install Options

```bash
./install.sh                 # Full interactive install
./install.sh --packages-only # Install packages only
./install.sh --deploy-only   # Deploy configs only
./install.sh --help          # Show help
```

## Configuration Structure

```
~/.config/hypr/
├── hyprland.lua              # Main config (Lua)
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
    ├── wallpaperengine.sh    # Wallpaper Engine manager
    ├── wppicker.sh           # Rofi wallpaper picker
    ├── volume.sh             # Volume controls + notifications
    ├── brightness.sh         # Brightness controls
    ├── screenshot.sh         # Area screenshot (grim+slurp)
    └── ...
```

## Wallpaper Keybinds

| Key | Action |
|-----|--------|
| `SUPER + W` | Waypaper GUI (browse & set wallpapers) |
| `SUPER + SHIFT + W` | Rofi picker (quick pick + matugen colors) |
| `SUPER + ALT + W` | Toggle linux-wallpaperengine (animated) |

## Wallpaper Engine Setup

1. Install Steam and purchase Wallpaper Engine
2. Subscribe to wallpapers in the Steam Workshop
3. Install `linux-wallpaperengine-git` from AUR
4. Press `SUPER + ALT + W` to browse and activate animated wallpapers

## Waypaper Configuration

Waypaper is configured at `~/.config/waypaper/config.ini` with:
- Backend: `swww` (for smooth transitions)
- Post-command: `matugen image $wallpaper` (auto color generation)
- Supports switching to `linux-wallpaperengine` backend for animated wallpapers

## Credits

- [Hyprland](https://hypr.land) - Wayland compositor
- [linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine) - Animated wallpapers
- [waypaper](https://github.com/anufrievroman/waypaper) - GUI wallpaper manager
- [matugen](https://github.com/InioX/matugen) - Material You color generation
- [JaKooLit](https://github.com/JaKooLit) - Script inspiration
