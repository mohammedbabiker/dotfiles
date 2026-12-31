--     _         _            _             _
--    / \  _   _| |_ ___  ___| |_ __ _ _ __| |_
--   / _ \| | | | __/ _ \/ __| __/ _` | '__| __|
--  / ___ \ |_| | || (_) \__ \ || (_| | |  | |_
-- /_/   \_\__,_|\__\___/|___/\__\__,_|_|   \__|
--
-- mohammedbabiker 2027 (migrated to Hyprland Lua)

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
    hl.exec_cmd("xpad")
    hl.exec_cmd("~/.config/hypr/scripts/swayidle.sh")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

    -- hl.exec_cmd("~/.config/hypr/scripts/start-notion.sh")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

