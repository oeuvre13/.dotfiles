-- Programs and shared variables (replaces the $variables from envvar.conf / keybind.conf)

local M = {}

M.mainMod = "SUPER" -- "Windows" key as main modifier

M.screenshotDirFile = "$HOME/Pictures/Screenshots/screenshot-$(date +%Y%m%d-%H%M%S).png"

M.terminal    = "ghostty"
M.fileManager = "dolphin"
M.menu        = "wofi --show drun"
-- M.browser  = "zen-browser"
M.browser     = "brave --ozone-platform=wayland"
-- M.snip     = 'grim -g "$(slurp)" - | wl-copy'
M.snip        = "grimblast copysave area " .. M.screenshotDirFile
M.monitor     = "ghostty -e watch -n 3 upower -i /org/freedesktop/UPower/devices/battery_BAT0"
M.nnn         = "ghostty -e zsh -i -c 'nnn -adeHi'"

-- M.w1 = 'hyprctl hyprpaper wallpaper "eDP-2,/home/oeuvre/Pictures/1351642.png"'
-- M.w2 = 'hyprctl hyprpaper wallpaper "eDP-2,/home/oeuvre/Pictures/1358147.png"'

-- Monitor names
M.mainMon = "eDP-1"
M.mon2    = "DP-3"

return M
