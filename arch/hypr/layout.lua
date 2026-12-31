--  _                            _
-- | |    __ _ _   _  ___  _   _| |_
-- | |   / _` | | | |/ _ \| | | | __|
-- | |__| (_| | |_| | (_) | |_| | |_
-- |_____\__,_|\__, |\___/ \__,_|\__|
--             |___/
-- mohammedbabiker 2027 (migrated to Hyprland Lua)

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 5,
        border_size = 1,
        col = {
          active_border = { colors = { "rgba(bb9af7ff)", "rgba(b4f9f8ff)" }, angle = 45 },
          inactive_border = "rgba(595959aa)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },
    dwindle = {
        -- pseudotile = true,
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
})

-- Replaces removed `gestures { workspace_swipe = on }`
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

