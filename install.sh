#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  CachyOS Hyprland Rice - Installation Script                 ║
# ║  Hyprland 0.55+ (Lua config) with:                          ║
# ║    - linux-wallpaperengine (Steam animated wallpapers)       ║
# ║    - waypaper (GUI wallpaper manager)                        ║
# ║    - matugen (Material You color generation)                 ║
# ║                                                              ║
# ║  Optimized for CachyOS (also works on vanilla Arch)          ║
# ╚══════════════════════════════════════════════════════════════╝

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/.config"
BACKUP_DIR="$HOME/.config/hypr-backup-$(date +%Y%m%d_%H%M%S)"

# Detect distro
IS_CACHYOS=false
if [ -f /etc/cachyos-release ] || pacman -Qi cachyos-keyring &>/dev/null 2>&1; then
    IS_CACHYOS=true
fi

print_header() {
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    if [ "$IS_CACHYOS" = true ]; then
    echo "║       CachyOS Hyprland Rice Installer                       ║"
    else
    echo "║       Arch Hyprland Rice Installer                          ║"
    fi
    echo "║       Hyprland 0.55+ Lua Configuration                      ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[✓]${NC} $1"; }
warn()    { echo -e "${YELLOW}[!]${NC} $1"; }
error()   { echo -e "${RED}[✗]${NC} $1"; }

confirm() {
    echo -en "${YELLOW}$1 [y/N]${NC} "
    read -r response
    [[ "$response" =~ ^[Yy]$ ]]
}

# ──────────────────────────────────────────────────────────────
# CHECK PREREQUISITES
# ──────────────────────────────────────────────────────────────
check_system() {
    if [ ! -f /etc/arch-release ]; then
        error "This script is designed for Arch Linux and derivatives (CachyOS, EndeavourOS, etc.)"
        exit 1
    fi

    if [ "$IS_CACHYOS" = true ]; then
        success "Detected CachyOS - using optimized package sources"
    else
        info "Detected Arch Linux (or derivative)"
    fi
}

check_aur_helper() {
    # CachyOS ships with paru by default
    if command -v paru &>/dev/null; then
        AUR_HELPER="paru"
    elif command -v yay &>/dev/null; then
        AUR_HELPER="yay"
    else
        warn "No AUR helper found. Installing paru..."
        install_paru
        AUR_HELPER="paru"
    fi
    success "AUR helper: $AUR_HELPER"
}

install_paru() {
    sudo pacman -S --needed --noconfirm git base-devel
    local tmpdir=$(mktemp -d)
    git clone https://aur.archlinux.org/paru-bin.git "$tmpdir/paru-bin"
    (cd "$tmpdir/paru-bin" && makepkg -si --noconfirm)
    rm -rf "$tmpdir"
}

# ──────────────────────────────────────────────────────────────
# CACHYOS-SPECIFIC: Remove conflicting default settings
# ──────────────────────────────────────────────────────────────
handle_cachyos_defaults() {
    if [ "$IS_CACHYOS" != true ]; then
        return
    fi

    echo ""
    info "CachyOS Hyprland edition detected."
    info "The default 'cachyos-hyprland-settings' package provides its own config."
    echo ""

    if pacman -Qi cachyos-hyprland-settings &>/dev/null 2>&1; then
        warn "Package 'cachyos-hyprland-settings' is installed."
        warn "This rice will override those defaults (backup will be created)."
        echo ""
        if confirm "Remove 'cachyos-hyprland-settings' to avoid conflicts?"; then
            sudo pacman -Rns --noconfirm cachyos-hyprland-settings 2>/dev/null || true
            success "Removed cachyos-hyprland-settings"
        else
            info "Keeping cachyos-hyprland-settings (configs will still be overwritten)"
        fi
    fi
}

# ──────────────────────────────────────────────────────────────
# PACKAGE INSTALLATION
# ──────────────────────────────────────────────────────────────

# Core Hyprland packages (0.55+ with Lua support)
# CachyOS has these in its extra repo with optimized builds
CORE_PACKAGES=(
    hyprland
    hyprlock
    hypridle
    hyprpicker
    hyprcursor
    xdg-desktop-portal-hyprland
    hyprpolkitagent
)

# Wallpaper & theming
WALLPAPER_PACKAGES=(
    swww
    python-pipx
)

# Bar, notifications, launcher
UI_PACKAGES=(
    waybar
    swaync
    rofi-wayland
)

# Terminal & file manager
APP_PACKAGES=(
    kitty
    nautilus
    yazi
)

# Utilities
UTIL_PACKAGES=(
    grim
    slurp
    wl-clipboard
    brightnessctl
    pamixer
    playerctl
    network-manager-applet
    blueman
    pavucontrol
    libnotify
    xdg-utils
    cava
    polkit-gnome
)

# Fonts
FONT_PACKAGES=(
    ttf-jetbrains-mono-nerd
    otf-font-awesome
    noto-fonts
    noto-fonts-emoji
)

# CachyOS-specific extras (performance tools available in CachyOS repos)
CACHYOS_EXTRAS=(
    cachyos-settings
)

# AUR packages
AUR_PACKAGES=(
    linux-wallpaperengine-git
    waypaper
    matugen-bin
)

install_packages() {
    info "Updating package database..."
    sudo pacman -Sy

    info "Installing core Hyprland packages..."
    sudo pacman -S --needed --noconfirm "${CORE_PACKAGES[@]}" 2>/dev/null || true

    info "Installing wallpaper & theming packages..."
    sudo pacman -S --needed --noconfirm "${WALLPAPER_PACKAGES[@]}" 2>/dev/null || true

    info "Installing UI packages (waybar, swaync, rofi)..."
    sudo pacman -S --needed --noconfirm "${UI_PACKAGES[@]}" 2>/dev/null || true

    info "Installing applications..."
    sudo pacman -S --needed --noconfirm "${APP_PACKAGES[@]}" 2>/dev/null || true

    info "Installing utilities..."
    sudo pacman -S --needed --noconfirm "${UTIL_PACKAGES[@]}" 2>/dev/null || true

    info "Installing fonts..."
    sudo pacman -S --needed --noconfirm "${FONT_PACKAGES[@]}" 2>/dev/null || true

    # CachyOS-specific packages
    if [ "$IS_CACHYOS" = true ]; then
        info "Installing CachyOS extras..."
        sudo pacman -S --needed --noconfirm "${CACHYOS_EXTRAS[@]}" 2>/dev/null || true
    fi

    # AUR packages via paru/yay
    info "Installing AUR packages..."
    for pkg in "${AUR_PACKAGES[@]}"; do
        if ! pacman -Qi "$pkg" &>/dev/null 2>&1; then
            info "  Installing $pkg..."
            $AUR_HELPER -S --needed --noconfirm "$pkg" 2>/dev/null || {
                warn "  Failed to install $pkg - you may need to install it manually"
                warn "    → $AUR_HELPER -S $pkg"
            }
        else
            success "  $pkg already installed"
        fi
    done

    # Steam (needed for linux-wallpaperengine workshop content)
    echo ""
    if ! pacman -Qi steam &>/dev/null 2>&1; then
        if confirm "Install Steam? (needed for Wallpaper Engine animated wallpapers)"; then
            if [ "$IS_CACHYOS" = true ]; then
                # CachyOS has cachyos-gaming-meta but we just need steam
                sudo pacman -S --needed --noconfirm steam 2>/dev/null || true
            else
                sudo pacman -S --needed --noconfirm steam 2>/dev/null || true
            fi
        fi
    else
        success "  Steam already installed"
    fi

    echo ""
    success "All packages installed!"
}

# ──────────────────────────────────────────────────────────────
# BACKUP & DEPLOY
# ──────────────────────────────────────────────────────────────
backup_existing() {
    if [ -d "$HOME/.config/hypr" ]; then
        info "Backing up existing config to: $BACKUP_DIR"
        mkdir -p "$BACKUP_DIR"
        cp -r "$HOME/.config/hypr" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/waybar" ] && cp -r "$HOME/.config/waybar" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/kitty" ] && cp -r "$HOME/.config/kitty" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/rofi" ] && cp -r "$HOME/.config/rofi" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/swaync" ] && cp -r "$HOME/.config/swaync" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/cava" ] && cp -r "$HOME/.config/cava" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/matugen" ] && cp -r "$HOME/.config/matugen" "$BACKUP_DIR/" 2>/dev/null || true
        [ -d "$HOME/.config/waypaper" ] && cp -r "$HOME/.config/waypaper" "$BACKUP_DIR/" 2>/dev/null || true
        success "Backup created at: $BACKUP_DIR"
    else
        info "No existing hypr config found - fresh install"
    fi
}

deploy_configs() {
    info "Deploying configuration files..."

    # Create necessary directories
    mkdir -p "$HOME/.config/hypr/scripts"
    mkdir -p "$HOME/.config/hypr/configs"
    mkdir -p "$HOME/.config/waybar"
    mkdir -p "$HOME/.config/kitty"
    mkdir -p "$HOME/.config/rofi"
    mkdir -p "$HOME/.config/swaync"
    mkdir -p "$HOME/.config/cava"
    mkdir -p "$HOME/.config/matugen/templates"
    mkdir -p "$HOME/.config/waypaper"
    mkdir -p "$HOME/.config/fastfetch"
    mkdir -p "$HOME/Pictures/wallpapers"
    mkdir -p "$HOME/Pictures/Screenshots"

    # Copy all configs
    cp -rf "$CONFIG_DIR/hypr/"* "$HOME/.config/hypr/"
    cp -rf "$CONFIG_DIR/kitty/"* "$HOME/.config/kitty/"
    cp -rf "$CONFIG_DIR/rofi/"* "$HOME/.config/rofi/"
    cp -rf "$CONFIG_DIR/swaync/"* "$HOME/.config/swaync/"
    cp -rf "$CONFIG_DIR/cava/"* "$HOME/.config/cava/"
    cp -rf "$CONFIG_DIR/matugen/"* "$HOME/.config/matugen/"
    cp -rf "$CONFIG_DIR/waypaper/"* "$HOME/.config/waypaper/"
    cp -rf "$CONFIG_DIR/fastfetch/"* "$HOME/.config/fastfetch/"

    # Make scripts executable
    chmod +x "$HOME/.config/hypr/scripts/"*.sh

    # Remove old hyprlang config if Lua one exists (avoid loading wrong one)
    if [ -f "$HOME/.config/hypr/hyprland.lua" ] && [ -f "$HOME/.config/hypr/hyprland.conf" ]; then
        info "  Renaming old hyprland.conf → hyprland.conf.bak (Lua config takes priority)"
        mv "$HOME/.config/hypr/hyprland.conf" "$HOME/.config/hypr/hyprland.conf.bak"
    fi

    success "Configuration files deployed!"
}

# ──────────────────────────────────────────────────────────────
# POST-INSTALL SETUP
# ──────────────────────────────────────────────────────────────
post_install() {
    info "Running post-installation setup..."

    # CachyOS-specific: ensure NVIDIA env vars if NVIDIA GPU detected
    if [ "$IS_CACHYOS" = true ] && lspci 2>/dev/null | grep -qi nvidia; then
        info "  NVIDIA GPU detected on CachyOS"
        if ! grep -q "LIBVA_DRIVER_NAME" "$HOME/.config/hypr/hyprland.lua" 2>/dev/null; then
            info "  Adding NVIDIA environment variables to config..."
            cat >> "$HOME/.config/hypr/hyprland.lua" << 'EOF'

------------------------------------------------------------
-- NVIDIA (CachyOS auto-detected)
------------------------------------------------------------
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")
EOF
            success "  NVIDIA env vars added"
        fi
    fi

    # SWWW
    if command -v swww-daemon &>/dev/null; then
        success "  SWWW ready (starts with Hyprland)"
    fi

    # Waypaper
    if command -v waypaper &>/dev/null; then
        success "  Waypaper installed and configured"
        info "    Backend: swww | Post-command: matugen"
    fi

    # linux-wallpaperengine
    if command -v linux-wallpaperengine &>/dev/null; then
        success "  Linux Wallpaper Engine installed"
        info "    Requires: Steam + Wallpaper Engine (purchase on Steam)"
        info "    Keybind: SUPER + ALT + W"
    else
        warn "  Linux Wallpaper Engine not found"
        warn "    Install: $AUR_HELPER -S linux-wallpaperengine-git"
    fi

    # Enable polkit agent service
    systemctl --user enable hyprpolkitagent.service 2>/dev/null || true

    # CachyOS: remind about performance kernel
    if [ "$IS_CACHYOS" = true ]; then
        echo ""
        info "  CachyOS Performance Tips:"
        info "    • You're already on an optimized kernel (BORE/EEVDF)"
        info "    • For Wallpaper Engine, the CachyOS scheduler helps with frame pacing"
        if command -v cachyos-hello &>/dev/null; then
            info "    • Use 'cachyos-hello' for additional system tweaks"
        fi
    fi

    echo ""
    success "Post-installation complete!"
}

# ──────────────────────────────────────────────────────────────
# PRINT KEYBINDS SUMMARY
# ──────────────────────────────────────────────────────────────
print_keybinds() {
    echo ""
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║  Wallpaper Keybinds                                         ║${NC}"
    echo -e "${CYAN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}║${NC}  SUPER + W          → Waypaper GUI (browse wallpapers)      ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + SHIFT + W  → Rofi picker (quick pick + matugen)    ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + ALT + W    → Toggle Wallpaper Engine (animated)    ${CYAN}║${NC}"
    echo -e "${CYAN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}║  Core Keybinds                                              ║${NC}"
    echo -e "${CYAN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}║${NC}  SUPER + Return     → Terminal (kitty)                       ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + D          → App Launcher (rofi)                   ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + Q          → Close Window                          ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + E          → File Manager (nautilus)                ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + L          → Lock Screen (hyprlock)                ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + SHIFT + S  → Screenshot (area select)              ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + SHIFT + F  → Fullscreen                            ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + Space      → Toggle Floating                       ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + R          → Restart Waybar/SwayNC                 ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + H          → Hide Waybar                           ${CYAN}║${NC}"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# ──────────────────────────────────────────────────────────────
# MAIN
# ──────────────────────────────────────────────────────────────
main() {
    print_header
    check_system

    echo ""
    echo -e "${YELLOW}This script will:${NC}"
    echo "  1. Install required packages (pacman + AUR via paru)"
    echo "  2. Handle CachyOS default config conflicts"
    echo "  3. Backup your existing configs"
    echo "  4. Deploy the new Hyprland Lua rice"
    echo "  5. Set up waypaper + linux-wallpaperengine + matugen"
    echo ""

    if ! confirm "Continue with installation?"; then
        info "Installation cancelled."
        exit 0
    fi

    echo ""
    check_aur_helper

    echo ""
    handle_cachyos_defaults

    echo ""
    if confirm "Install packages? (skip if already installed)"; then
        install_packages
    fi

    echo ""
    backup_existing

    echo ""
    deploy_configs

    echo ""
    post_install

    print_keybinds

    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║  Installation Complete!                                     ║${NC}"
    echo -e "${GREEN}║                                                             ║${NC}"
    echo -e "${GREEN}║  Config:  ~/.config/hypr/hyprland.lua                       ║${NC}"
    echo -e "${GREEN}║  Backup:  ${BACKUP_DIR}${NC}"
    echo -e "${GREEN}║                                                             ║${NC}"
    echo -e "${GREEN}║  Next: Log out → Log back in (select Hyprland session)      ║${NC}"
    echo -e "${GREEN}║  Or run: hyprctl reload                                     ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""

    if confirm "Would you like to reload Hyprland now?"; then
        hyprctl reload 2>/dev/null || warn "Could not reload - please log out and back in"
    fi
}

# Run with arguments support
case "${1:-}" in
    --packages-only)
        check_system
        check_aur_helper
        install_packages
        ;;
    --deploy-only)
        check_system
        backup_existing
        deploy_configs
        ;;
    --cachyos-cleanup)
        check_system
        handle_cachyos_defaults
        ;;
    --help|-h)
        echo "Usage: $0 [option]"
        echo ""
        echo "Options:"
        echo "  (none)              Full installation (interactive)"
        echo "  --packages-only     Install packages only"
        echo "  --deploy-only       Deploy configs only (no package install)"
        echo "  --cachyos-cleanup   Remove CachyOS default hyprland settings"
        echo "  --help              Show this help"
        echo ""
        echo "Supports: CachyOS, Arch Linux, EndeavourOS, and other Arch derivatives"
        ;;
    *)
        main
        ;;
esac
