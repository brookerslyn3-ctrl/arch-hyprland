-- ╔══════════════════════════════════════════════════════════════╗
-- ║  Tags, Window Rules, and Layer Rules                        ║
-- ╚══════════════════════════════════════════════════════════════╝

------------------------------------------------------------
-- TAGS
------------------------------------------------------------
hl.windowrule({ ["match:class"] = "^([Mm]pv|vlc)$", tag = "+multimedia_video" })
hl.windowrule({ ["match:class"] = "^(nm-applet|nm-connection-editor|blueman-manager|org.gnome.FileRoller)$", tag = "+settings" })
hl.windowrule({ ["match:class"] = "^(org.gnome.DiskUtility|wihotspot(-gui)?)$", tag = "+settings" })
hl.windowrule({ ["match:class"] = "^(org.gnome.SystemMonitor)$", tag = "+viewer" })
hl.windowrule({ ["match:class"] = "^(org.gnome.Evince)$", tag = "+viewer" })
hl.windowrule({ ["match:class"] = "^(eog|org.gnome.Loupe)$", tag = "+viewer" })

------------------------------------------------------------
-- APPLICATION OPACITY RULES
------------------------------------------------------------
hl.windowrule({ ["match:tag"] = "multimedia_video*", noblur = true })
hl.windowrule({ ["match:tag"] = "multimedia_video*", opacity = "1.0" })
hl.windowrule({ ["match:tag"] = "settings*", opacity = "0.8" })
hl.windowrule({ ["match:class"] = "^(org.gnome.Nautilus)$", opacity = "0.8" })
hl.windowrule({ ["match:class"] = "^(gedit|org.gnome.TextEditor|mousepad)$", opacity = "0.9" })
hl.windowrule({ ["match:class"] = "^(org.pulseaudio.pavucontrol)$", opacity = "0.9" })
hl.windowrule({ ["match:class"] = "^(kitty)$", opacity = "0.9" })
hl.windowrule({ ["match:class"] = "^(discord|vesktop|org.telegram.desktop)$", opacity = "0.85 override 0.7 override 1 override" })
hl.windowrule({ ["match:class"] = "^(Spotify)$", opacity = "0.8 override 0.6 override 1 override" })
hl.windowrule({ ["match:class"] = "^(zen)$", opacity = "0.9 override 0.7 override 1 override" })

------------------------------------------------------------
-- FLOATING RULES
------------------------------------------------------------
hl.windowrule({ ["match:tag"] = "settings*", float = true })
hl.windowrule({ ["match:tag"] = "viewer*", float = true })
hl.windowrule({ ["match:tag"] = "multimedia_video*", float = true })
hl.windowrule({ ["match:tag"] = "multimedia_video*", size = "900 506" })
hl.windowrule({ ["match:class"] = "^(org.pulseaudio.pavucontrol)$", float = true })
hl.windowrule({ ["match:class"] = "^(org.pulseaudio.pavucontrol)$", size = "50% 60%" })

-- Suppress maximize requests
hl.windowrule({ ["match:class"] = ".*", suppressevent = "maximize" })

-- Fix XWayland drag issues
hl.windowrule({ ["match:class"] = "^$", ["match:title"] = "^$", ["match:xwayland"] = true, ["match:float"] = true, nofocus = true })

------------------------------------------------------------
-- POP UPS AND DIALOGUES
------------------------------------------------------------
hl.windowrule({ ["match:title"] = "^(Save As|Save a File|Pick Files)$", float = true })
hl.windowrule({ ["match:title"] = "^(Save As|Save a File|Pick Files)$", size = "50% 60%" })
hl.windowrule({ ["match:title"] = "^(Save As|Save a File|Pick Files)$", center = true })
hl.windowrule({ ["match:title"] = "(Open Files)", float = true })
hl.windowrule({ ["match:title"] = "(Open Files)", size = "70% 60%" })

------------------------------------------------------------
-- WALLPAPER ENGINE RULES
------------------------------------------------------------
-- linux-wallpaperengine windows should be below everything
hl.windowrule({ ["match:class"] = "^(linux-wallpaperengine)$", noblur = true })
hl.windowrule({ ["match:class"] = "^(linux-wallpaperengine)$", nofocus = true })
hl.windowrule({ ["match:class"] = "^(linux-wallpaperengine)$", noshadow = true })

-- Waypaper GUI
hl.windowrule({ ["match:class"] = "^(waypaper)$", float = true })
hl.windowrule({ ["match:class"] = "^(waypaper)$", size = "60% 70%" })
hl.windowrule({ ["match:class"] = "^(waypaper)$", center = true })

------------------------------------------------------------
-- LAYER RULES
------------------------------------------------------------
hl.layerrule({ ["match:namespace"] = "waybar", blur = true })
hl.layerrule({ ["match:namespace"] = "waybar", ignorealpha = "0.5" })
hl.layerrule({ ["match:tag"] = "notif*", ignorealpha = "0.5" })
hl.layerrule({ ["match:namespace"] = "logout_dialog", blur = true })

-- SwayNC blur & xray
hl.layerrule({ ["match:namespace"] = "swaync-control-center", blur = true })
hl.layerrule({ ["match:namespace"] = "swaync-notification-window", blur = true })
hl.layerrule({ ["match:namespace"] = "swaync-control-center", ignorezero = true })
hl.layerrule({ ["match:namespace"] = "swaync-notification-window", ignorezero = true })
hl.layerrule({ ["match:namespace"] = "swaync-control-center", ignorealpha = "0.5" })
hl.layerrule({ ["match:namespace"] = "swaync-notification-window", ignorealpha = "0.5" })
hl.layerrule({ ["match:namespace"] = "swaync-control-center", xray = "0" })
hl.layerrule({ ["match:namespace"] = "swaync-notification-window", xray = "0" })
