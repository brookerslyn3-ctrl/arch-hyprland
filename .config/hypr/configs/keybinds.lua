-- ╔══════════════════════════════════════════════════════════════╗
-- ║  Keybindings Configuration                                  ║
-- ╚══════════════════════════════════════════════════════════════╝

local mainMod = "SUPER"
local scriptsDir = os.getenv("HOME") .. "/.config/hypr/scripts"

------------------------------------------------------------
-- APPLICATION LAUNCHERS
------------------------------------------------------------
hl.bind(mainMod .. " + Return", hl.dsp.exec(terminal))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec("[float; size 800 550] " .. terminal))
hl.bind(mainMod .. " + Q", hl.dsp.killactive())
hl.bind("CTRL + ALT + Delete", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec(fileManager))
hl.bind(mainMod .. " + Space", hl.dsp.togglefloating())
hl.bind(mainMod .. " + D", hl.dsp.exec(menu))
hl.bind(mainMod .. " + P", hl.dsp.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.togglesplit())
hl.bind(mainMod .. " + R", hl.dsp.exec(scriptsDir .. "/wbrestart.sh"))
hl.bind(mainMod .. " + B", hl.dsp.exec("xdg-open https://"))
hl.bind(mainMod .. " + L", hl.dsp.exec(scriptsDir .. "/hyprlock.sh"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.fullscreen())
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec(scriptsDir .. "/screenshot.sh"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec(scriptsDir .. "/KillActiveProcess.sh"))
hl.bind(mainMod .. " + C", hl.dsp.exec("hyprpicker -a"))
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec(scriptsDir .. "/WaybarStyles.sh"))
hl.bind(mainMod .. " + ALT + B", hl.dsp.exec(scriptsDir .. "/WaybarLayout.sh"))
hl.bind(mainMod .. " + H", hl.dsp.exec("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec("kitty yazi"))

------------------------------------------------------------
-- WALLPAPER KEYBINDS
------------------------------------------------------------
-- Waypaper GUI (wallpaper picker with preview)
hl.bind(mainMod .. " + W", hl.dsp.exec("waypaper"))
-- Quick wallpaper picker via rofi (legacy, with matugen)
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec(scriptsDir .. "/wppicker.sh"))
-- Linux Wallpaper Engine toggle (animated wallpapers)
hl.bind(mainMod .. " + ALT + W", hl.dsp.exec(scriptsDir .. "/wallpaperengine.sh"))

------------------------------------------------------------
-- WINDOW FOCUS
------------------------------------------------------------
hl.bind(mainMod .. " + left", hl.dsp.movefocus("l"))
hl.bind(mainMod .. " + right", hl.dsp.movefocus("r"))
hl.bind(mainMod .. " + up", hl.dsp.movefocus("u"))
hl.bind(mainMod .. " + down", hl.dsp.movefocus("d"))

------------------------------------------------------------
-- MOVE WINDOWS
------------------------------------------------------------
hl.bind(mainMod .. " + CTRL + left", hl.dsp.movewindow("l"))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.movewindow("r"))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.movewindow("u"))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.movewindow("d"))

------------------------------------------------------------
-- RESIZE WINDOWS
------------------------------------------------------------
hl.binde(mainMod .. " + SHIFT + left", hl.dsp.resizeactive("-50 0"))
hl.binde(mainMod .. " + SHIFT + right", hl.dsp.resizeactive("50 0"))
hl.binde(mainMod .. " + SHIFT + up", hl.dsp.resizeactive("0 -50"))
hl.binde(mainMod .. " + SHIFT + down", hl.dsp.resizeactive("0 50"))

------------------------------------------------------------
-- WORKSPACES
------------------------------------------------------------
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.workspace(i))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.movetoworkspace(i))
end
hl.bind(mainMod .. " + 0", hl.dsp.workspace(10))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.movetoworkspace(10))

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.workspace("e+1"))
hl.bind(mainMod .. " + mouse_up", hl.dsp.workspace("e-1"))

------------------------------------------------------------
-- MOUSE BINDS
------------------------------------------------------------
hl.bindm(mainMod .. " + mouse:272", hl.dsp.movewindow())
hl.bindm(mainMod .. " + mouse:273", hl.dsp.resizewindow())

------------------------------------------------------------
-- MEDIA KEYS
------------------------------------------------------------
hl.bindel(" + XF86AudioRaiseVolume", hl.dsp.exec(scriptsDir .. "/volume.sh --inc"))
hl.bindel(" + XF86AudioLowerVolume", hl.dsp.exec(scriptsDir .. "/volume.sh --dec"))
hl.bindel(" + XF86AudioMute", hl.dsp.exec(scriptsDir .. "/volume.sh --toggle"))
hl.bindel(" + XF86AudioMicMute", hl.dsp.exec("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bindel(" + XF86MonBrightnessUp", hl.dsp.exec(scriptsDir .. "/brightness.sh --inc"))
hl.bindel(" + XF86MonBrightnessDown", hl.dsp.exec(scriptsDir .. "/brightness.sh --dec"))

-- Media playerctl
hl.bindl(" + XF86AudioNext", hl.dsp.exec("playerctl next"))
hl.bindl(" + XF86AudioPause", hl.dsp.exec("playerctl play-pause"))
hl.bindl(" + XF86AudioPlay", hl.dsp.exec("playerctl play-pause"))
hl.bindl(" + XF86AudioPrev", hl.dsp.exec("playerctl previous"))
