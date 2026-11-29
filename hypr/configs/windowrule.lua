-- Window rules (all were commented out in the old config; kept commented, in new syntax)
-- See https://wiki.hypr.land/configuring/core/rules/

-- hl.window_rule({
--     name  = "float-kitty",
--     match = { class = "^(kitty)$", title = "^(kitty)$" },
--     float = true,
-- })

-- hl.window_rule({
--     name  = "float-dolphin",
--     match = { class = "^(org.kde.dolphin)$" },
--     float = true,
-- })

-- hl.window_rule({
--     name  = "portal-gtk",
--     match = { class = "^(xdg-desktop-portal-gtk)$" },
--     float = true,
--     -- size = "1200 800",
-- })

-- Ignore maximize requests from apps. You'll probably like this.
-- hl.window_rule({
--     name  = "suppress-maximize-events",
--     match = { class = ".*" },
--     suppress_event = "maximize",
-- })

-- Fix some dragging issues with XWayland
-- hl.window_rule({
--     name  = "fix-xwayland-drags",
--     match = {
--         class      = "^$",
--         title      = "^$",
--         xwayland   = true,
--         float      = true,
--         fullscreen = false,
--         pin        = false,
--     },
--     no_focus = true,
-- })

-- Blur behind wofi; ignore_alpha keeps the transparent shadow area unblurred
hl.layer_rule({
    match = { namespace = "wofi" },
    blur = true,
    ignore_alpha = 0.5,
})

-- Always open Okular on workspace 4
hl.window_rule({
    name      = "okular-ws4",
    match     = { class = "^(org.kde.okular)$" },
    workspace = "4",
})
