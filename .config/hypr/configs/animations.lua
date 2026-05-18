-- ╔══════════════════════════════════════════════════════════════╗
-- ║  Animations Configuration                                   ║
-- ╚══════════════════════════════════════════════════════════════╝

hl.config({
    animations = {
        enabled = true,
    },
})

-- Bezier curves
hl.bezier({ name = "myBezier", p1 = 0.05, p2 = 0.9, p3 = 0.1, p4 = 1.05 })
hl.bezier({ name = "been", p1 = 0.24, p2 = 0.9, p3 = 0.25, p4 = 0.91 })
hl.bezier({ name = "been2", p1 = 0.0, p2 = 0.94, p3 = 0.5, p4 = 0.99 })
hl.bezier({ name = "menu_decel", p1 = 0.1, p2 = 1.0, p3 = 0.0, p4 = 1.0 })
hl.bezier({ name = "linear", p1 = 0.0, p2 = 0.0, p3 = 1.0, p4 = 1.0 })
hl.bezier({ name = "wind", p1 = 0.05, p2 = 0.9, p3 = 0.1, p4 = 1.05 })
hl.bezier({ name = "winIn", p1 = 0.1, p2 = 1.1, p3 = 0.1, p4 = 1.1 })
hl.bezier({ name = "winOut", p1 = 0.3, p2 = -0.3, p3 = 0.0, p4 = 1.0 })
hl.bezier({ name = "slow", p1 = 0.0, p2 = 0.85, p3 = 0.3, p4 = 1.0 })
hl.bezier({ name = "overshot", p1 = 0.7, p2 = 0.6, p3 = 0.1, p4 = 1.1 })
hl.bezier({ name = "bounce", p1 = 1.1, p2 = 1.6, p3 = 0.1, p4 = 0.85 })
hl.bezier({ name = "sligshot", p1 = 1.0, p2 = -1.0, p3 = 0.15, p4 = 1.25 })
hl.bezier({ name = "nice", p1 = 0.0, p2 = 6.9, p3 = 0.5, p4 = -4.20 })

-- Animations
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "slow", style = "popin" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "been", style = "popin 70%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "wind", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "linear" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "overshot" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "wind" })
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "bounce", style = "popin" })
