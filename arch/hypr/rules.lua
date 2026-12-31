--  ____        _
-- |  _ \ _   _| | ___  ___
-- | |_) | | | | |/ _ \/ __|
-- |  _ <| |_| | |  __/\__ \
-- |_| \_\\__,_|_|\___||___/
--
-- mohammedbabiker 2027 (migrated to Hyprland Lua)

-- Float / tile rules
-- hl.window_rule({ match = { class = "^(kitty)$" }, float = true })
hl.window_rule({ match = { class = "^(pavucontrol)$" }, float = true, center = true })
hl.window_rule({ match = { class = "^(blueman-manager)$" }, float = true, center = true })
hl.window_rule({ match = { class = "^(firefox)$" }, tile = true })

-- Opacity rules (active inactive)
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.92 0.88" })
hl.window_rule({ match = { class = "^(thunar)$" } })
hl.window_rule({ match = { class = "^(chromium)$" } })
-- hl.window_rule({ match = { class = "^(code)$" }, opacity = "0.9 0.9" })

-- Replaces legacy `nomaximizerequest`
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })
