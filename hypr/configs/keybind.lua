-- Keybinds
-- See https://wiki.hypr.land/configuring/core/binds/

local v   = require("configs/vars")
local mod = v.mainMod

local function key(k) return mod .. " + " .. k end

hl.bind(key("Return"), hl.dsp.exec_cmd(v.terminal))
hl.bind(key("W"),      hl.dsp.window.close())          -- was: killactive
--hl.bind(key("M"),      hl.dsp.exit())                  -- was: exit
hl.bind(key("M"),         hl.dsp.exec_cmd("loginctl lock-session")) -- lock
hl.bind(key("SHIFT + M"), hl.dsp.exit())                            -- log out
hl.bind(key("E"),      hl.dsp.exec_cmd(v.fileManager))
hl.bind(key("V"),      hl.dsp.window.float({ action = "toggle" })) -- was: togglefloating
hl.bind(key("R"),      hl.dsp.exec_cmd(v.menu))
hl.bind(key("P"),      hl.dsp.window.pseudo())         -- dwindle
-- hl.bind(key("SHIFT + J"), hl.dsp.layout("togglesplit")) -- dwindle
hl.bind(key("B"),         hl.dsp.exec_cmd(v.browser))
hl.bind(key("SHIFT + S"), hl.dsp.exec_cmd(v.snip))
hl.bind(key("N"),         hl.dsp.exec_cmd(v.nnn))
-- hl.bind(key("D"), hl.dsp.exec_cmd("~/.config/hypr/scripts/desktop.sh"))

-- Move focus with mainMod + hjkl
hl.bind(key("H"), hl.dsp.focus({ direction = "left" }))
hl.bind(key("L"), hl.dsp.focus({ direction = "right" }))
hl.bind(key("K"), hl.dsp.focus({ direction = "up" }))
hl.bind(key("J"), hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local k = i % 10 -- 10 maps to key 0
    hl.bind(key(k),              hl.dsp.focus({ workspace = i }))
    hl.bind(key("SHIFT + " .. k), hl.dsp.window.move({ workspace = i }))
end
-- hl.bind(key("1"), hl.dsp.exec_cmd(v.w1))
-- hl.bind(key("2"), hl.dsp.exec_cmd(v.w2))

-- Special workspace (scratchpad)
-- Your old config stacked 5 binds on SUPER+S; they ran in order on every press.
-- In Lua that is one bind running the same dispatchers in sequence.
hl.bind(key("S"), function()
    hl.dispatch(hl.dsp.workspace.toggle_special("magic"))
    hl.dispatch(hl.dsp.window.move({ workspace = "+0" }))
    hl.dispatch(hl.dsp.workspace.toggle_special("magic"))
    hl.dispatch(hl.dsp.window.move({ workspace = "special:magic" }))
    hl.dispatch(hl.dsp.workspace.toggle_special("magic"))
end)
-- Simpler stock version, if you prefer:
-- hl.bind(key("S"),         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(key("SHIFT + S"), hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(key("mouse_down"), hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key("mouse_up"),   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging (was: bindm)
hl.bind(key("mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key("mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness (was: bindel)
local el = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      el)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     el)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   el)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  el)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  el)

-- Requires playerctl (was: bindl)
-- hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
-- hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
