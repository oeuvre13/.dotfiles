-- Hyprland config (Lua, Hyprland >= 0.55)
-- https://wiki.hypr.land/configuring/
--
-- Each require() runs in its own scope, so shared values (programs, colors,
-- monitor names) live in modules that *return* a table and are required where needed.

require("configs/permission")
require("configs/monitor")
require("configs/envvar")
require("configs/autostart")
require("configs/appearance")
require("configs/input")
require("configs/keybind")
require("configs/windowrule")
