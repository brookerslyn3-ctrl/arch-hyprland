#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║  Restart Waybar and SwayNC                                   ║
# ╚══════════════════════════════════════════════════════════════╝

killall -9 swaync 2>/dev/null
killall -9 waybar 2>/dev/null

sleep 0.3

swaync &
waybar &
