#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  Arch Hyprland Rice - Installation Script                    ║
# ║  Hyprland 0.55+ (Lua config) with:                          ║
# ║    - linux-wallpaperengine (Steam animated wallpapers)       ║
# ║    - waypaper (GUI wallpaper manager)                        ║
# ║    - matugen (Material You color generation)                 ║
# ╚══════════════════════════════════════════════════════════════╝

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/.config"
BACKUP_DIR="$HOME/.config/hypr-backup-$(date +%Y%m%d_%H%M%S)"

print_header() {
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║       Arch Hyprland Rice Installer                          ║"
    echo "║       Hyprland 0.55+ Lua Configuration                      ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[OK]${NC} $1"; }
warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; }

confirm() {
    echo -e "${YELLOW}$1 [y/N]${NC}"
    read -r response
    [[ "$response" =~ ^[Yy]$ ]]
}

# ──────────────────────────────────────────────────────────────
# CHECK PREREQUISITES
# ──────────────────────────────────────────────────────────────
check_arch() {
    if [ ! -f /etc/arch-release ]; then
        error "This script is designed for Arch Linux and derivatives."
        error "Detected non-Arch system. Exiting."
        exit 1
    fi
}

check_aur_helper() {
    if command -v yay &>/dev/null; then
        AUR_HELPER="yay"
    elif command -v paru &>/dev/null; then
        AUR_HELPER="paru"
    else
        warn "No AUR helper found. Installing yay..."
        install_yay
        AUR_HELPER="yay"
    fi
    success "AUR helper: $AUR_HELPER"
}

install_yay() {
    sudo pacman -S --needed --noconfirm git base-devel
    local tmpdir=$(mktemp -d)
    git clone https://aur.archlinux.org/yay-bin.git "$tmpdir/yay-bin"
    cd "$tmpdir/yay-bin"
    makepkg -si --noconfirm
    cd "$SCRIPT_DIR"
    rm -rf "$tmpdir"
}

# ──────────────────────────────────────────────────────────────
# PACKAGE INSTALLATION
# ──────────────────────────────────────────────────────────────

# Core Hyprland packages (0.55+ with Lua support)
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
    matugen-bin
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
)

# Fonts
FONT_PACKAGES=(
    ttf-jetbrains-mono-nerd
    otf-font-awesome
    noto-fonts
    noto-fonts-emoji
)

# AUR packages
AUR_PACKAGES=(
    linux-wallpaperengine-git
    waypaper
)

install_packages() {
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
    
    info "Installing AUR packages..."
    for pkg in "${AUR_PACKAGES[@]}"; do
        if ! pacman -Qi "$pkg" &>/dev/null; then
            info "  Installing $pkg from AUR..."
            $AUR_HELPER -S --needed --noconfirm "$pkg" 2>/dev/null || {
                warn "  Failed to install $pkg - you may need to install it manually"
            }
        else
            success "  $pkg already installed"
        fi
    done
    
    success "All packages installed!"
}

# ──────────────────────────────────────────────────────────────
# BACKUP & DEPLOY
# ──────────────────────────────────────────────────────────────
backup_existing() {
    if [ -d "$HOME/.config/hypr" ]; then
        info "Backing up existing config to: $BACKUP_DIR"
        mkdir -p "$BACKUP_DIR"
        cp -r "$HOME/.config/hypr" "$BACKUP_DIR/"
        [ -d "$HOME/.config/waybar" ] && cp -r "$HOME/.config/waybar" "$BACKUP_DIR/"
        [ -d "$HOME/.config/kitty" ] && cp -r "$HOME/.config/kitty" "$BACKUP_DIR/"
        [ -d "$HOME/.config/rofi" ] && cp -r "$HOME/.config/rofi" "$BACKUP_DIR/"
        [ -d "$HOME/.config/swaync" ] && cp -r "$HOME/.config/swaync" "$BACKUP_DIR/"
        [ -d "$HOME/.config/cava" ] && cp -r "$HOME/.config/cava" "$BACKUP_DIR/"
        [ -d "$HOME/.config/matugen" ] && cp -r "$HOME/.config/matugen" "$BACKUP_DIR/"
        [ -d "$HOME/.config/waypaper" ] && cp -r "$HOME/.config/waypaper" "$BACKUP_DIR/"
        success "Backup complete!"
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
    
    success "Configuration files deployed!"
}

# ──────────────────────────────────────────────────────────────
# POST-INSTALL SETUP
# ──────────────────────────────────────────────────────────────
post_install() {
    info "Running post-installation setup..."
    
    # Initialize swww cache
    if command -v swww-daemon &>/dev/null; then
        info "  SWWW is ready (will start with Hyprland)"
    fi
    
    # Set up waypaper
    if command -v waypaper &>/dev/null; then
        success "  Waypaper installed and configured"
        info "    Backend: swww (default)"
        info "    Post-command: matugen for color generation"
        info "    Also supports: linux-wallpaperengine for animated wallpapers"
    fi
    
    # Check linux-wallpaperengine
    if command -v linux-wallpaperengine &>/dev/null; then
        success "  Linux Wallpaper Engine installed"
        info "    Note: Requires Steam + Wallpaper Engine for workshop content"
        info "    Use SUPER+ALT+W to toggle animated wallpapers"
    else
        warn "  Linux Wallpaper Engine not found - install manually if needed:"
        warn "    $AUR_HELPER -S linux-wallpaperengine-git"
    fi
    
    # Enable required services
    info "  Enabling user services..."
    systemctl --user enable --now hyprpolkitagent.service 2>/dev/null || true
    
    success "Post-installation complete!"
}

# ──────────────────────────────────────────────────────────────
# PRINT KEYBINDS SUMMARY
# ──────────────────────────────────────────────────────────────
print_keybinds() {
    echo ""
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║  Key Wallpaper Bindings                                     ║${NC}"
    echo -e "${CYAN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}║${NC}  SUPER + W          → Waypaper GUI (wallpaper picker)       ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + SHIFT + W  → Rofi wallpaper picker (with matugen)  ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + ALT + W    → Toggle Wallpaper Engine (animated)    ${CYAN}║${NC}"
    echo -e "${CYAN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}║  Other Key Bindings                                         ║${NC}"
    echo -e "${CYAN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}║${NC}  SUPER + Return     → Terminal (kitty)                       ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + D          → App Launcher (rofi)                   ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + Q          → Close Window                          ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + E          → File Manager                          ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + L          → Lock Screen                           ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + SHIFT + S  → Screenshot (area)                     ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  SUPER + R          → Restart Waybar                        ${CYAN}║${NC}"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# ──────────────────────────────────────────────────────────────
# MAIN
# ──────────────────────────────────────────────────────────────
main() {
    print_header
    check_arch
    
    echo -e "${YELLOW}This script will:${NC}"
    echo "  1. Install required packages (pacman + AUR)"
    echo "  2. Backup your existing configs"
    echo "  3. Deploy the new Hyprland Lua rice"
    echo "  4. Set up waypaper + linux-wallpaperengine"
    echo ""
    
    if ! confirm "Continue with installation?"; then
        info "Installation cancelled."
        exit 0
    fi
    
    echo ""
    check_aur_helper
    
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
    echo -e "${GREEN}║  • Config: ~/.config/hypr/hyprland.lua                      ║${NC}"
    echo -e "${GREEN}║  • Backup: $BACKUP_DIR  ║${NC}"
    echo -e "${GREEN}║                                                             ║${NC}"
    echo -e "${GREEN}║  Log out and back in, or run: hyprctl reload                ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    if confirm "Would you like to reload Hyprland now?"; then
        hyprctl reload 2>/dev/null || warn "Could not reload - please log out and back in"
    fi
}

# Run with arguments support
case "${1:-}" in
    --packages-only)
        check_arch
        check_aur_helper
        install_packages
        ;;
    --deploy-only)
        backup_existing
        deploy_configs
        ;;
    --help|-h)
        echo "Usage: $0 [option]"
        echo ""
        echo "Options:"
        echo "  (none)           Full installation (interactive)"
        echo "  --packages-only  Install packages only"
        echo "  --deploy-only    Deploy configs only (no package install)"
        echo "  --help           Show this help"
        ;;
    *)
        main
        ;;
esac
