-- Monitor module
-- See https://wiki.hypr.land/configuring/core/monitors/

local v = require("configs/vars")

hl.monitor({
    output   = v.mainMon,
    mode     = "2560x1600@60",
    position = "0x0",
    scale    = "1.6",
})

-- extend display
hl.monitor({
    output   = v.mon2,
    mode     = "preferred",
    position = "1600x0",
    scale    = "1",
})

-- mirror display
-- hl.monitor({ output = "", mode = "preferred", position = "1600x0", scale = "1", mirror = v.mainMon })

-- Workspace -> monitor bindings
for _, ws in ipairs({ 1, 2, 3, 4, 5 }) do
    hl.workspace_rule({ workspace = tostring(ws), monitor = v.mainMon })
end
for _, ws in ipairs({ 9, 10 }) do
    hl.workspace_rule({ workspace = tostring(ws), monitor = v.mon2 })
end


hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "1" })
