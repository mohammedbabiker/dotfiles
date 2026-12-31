--    _          _                 _   _
--   / \   _ __ (_)_ __ ___   __ _| |_(_) ___  _ __
--  / _ \ | '_ \| | '_ ` _ \ / _` | __| |/ _ \| '_ \
-- / ___ \| | | | | | | | | | (_| | |_| | (_) | | | |
--/_/   \_\_| |_|_|_| |_| |_|\__,_|\__|_|\___/|_| |_|
--
-- mohammedbabiker 2027 (migrated to Hyprland Lua)

hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("myBezier", {
    type = "bezier",
    points = { { 0.05, 0.9 }, { 0.1, 1.05 } },
})

hl.animation({ leaf = "windows",     enabled = true, speed = 3,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = false })
hl.animation({ leaf = "fade",        enabled = true, speed = 3,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 3,  bezier = "default" })
