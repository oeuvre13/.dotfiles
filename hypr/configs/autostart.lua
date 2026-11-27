-- Autostart module (replaces exec-once)
-- See https://wiki.hypr.land/configuring/core/autostart/

local v = require("configs/vars")

hl.on("hyprland.start", function()
    hl.exec_cmd("lxqt-policykit-agent")
    hl.exec_cmd("waybar & hyprpaper")
    hl.exec_cmd("hypridle") -- you have a hypridle.conf; it was never started before. Remove if you start it via systemd.

    -- [workspace N silent] exec rules -> second argument table
    hl.exec_cmd(v.browser,  { workspace = "1 silent" })
    hl.exec_cmd(v.terminal, { workspace = "2 silent" })
    hl.exec_cmd(v.monitor,  { workspace = "5 silent" })
end)
