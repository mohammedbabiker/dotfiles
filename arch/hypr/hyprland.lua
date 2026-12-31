hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.config({
    cursor = {
        no_hardware_cursors = true,
    },
    decoration = {
        blur = { enabled = false },
        shadow = { enabled = false },
    },
})

require("keybinds")
require("monitor")
require("environments")
require("input")
require("layout")
require("decoration")
require("animations")
require("misc")
require("rules")
require("keybinds")
require("autostart")
require("custom")
--require("plugins")
