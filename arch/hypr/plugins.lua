--  ____  _             _
-- |  _ \| |_   _  __ _(_)_ __  ___
-- | |_) | | | | |/ _` | | '_ \/ __|
-- |  __/| | |_| | (_| | | | | \__ \
-- |_|   |_|\__,_|\__, |_|_| |_|___/
--                |___/
--
-- mohammedbabiker 2024 (migrated to Hyprland Lua)

-- Guard prevents startup errors when hyprbars is not installed/loaded yet
if hl.plugin.hyprbars ~= nil then
    hl.config({
        plugin = {
            hyprbars = {
                bar_height = 20,
            },
        },
    })

    -- Buttons (R -> L): bg_color, size, icon, action
    hl.plugin.hyprbars.add_button({
        bg_color = "rgb(00f3f3)",
        size = 10,
        icon = "",
        action = "hyprctl dispatch 'hl.dsp.window.close()'",
    })

    hl.plugin.hyprbars.add_button({
        bg_color = "rgb(00f3f3)",
        size = 10,
        icon = "",
        action = [[hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })']],
    })

    -- hl.plugin.hyprbars.add_button({
    --     bg_color = "rgb(eeee11)",
    --     size = 10,
    --     icon = "",
    --     action = [[hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })']],
    -- })
end
