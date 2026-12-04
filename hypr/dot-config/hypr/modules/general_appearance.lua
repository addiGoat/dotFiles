require("modules.env")
hl.config({
    general = {
        gaps_in  = 10,
        gaps_out = 20,

        border_size = 0,
        col = {
            active_border   = "0xffa170e0",
        },

        resize_on_border = true,
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 0,
        rounding_power = 1,

        dim_inactive = true,
        dim_strength = 0.15,

        -- Change transparency of focused and unfocused windows
        inactive_opacity = 0.9,

        shadow = {
            enabled        = true,
            offset         = "5 5",
            range          = 0,
            render_power   = 2,
            color_inactive = "0xdc24273a",
            color          = "0xff7999d9",
        },

        blur = {
            enabled   = true,
            noise     = 0.018,
            passes    = 2,
            size      = 4,
            vibrancy  = 0.16,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true
    },

    misc = {
        animate_manual_resizes = true,
        animate_mouse_windowdragging = true,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("customEase", { type = "bezier", points = { {0.344, 1.636}, {0.061, 0.822} } })
hl.curve("ease", { type = "bezier", points = { {0.25, 0.1}, {0.25, 1.0} } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 0.51, stiffness = 229, dampening = 18 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.3, bezier = "customEase", style = "slide", })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.0, bezier = "customEase", style = "gnomed", })
hl.animation({ leaf = "fade", enabled = true, speed = 0.5, bezier = "quick", })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.0, bezier = "ease", style = "slide", })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 6.0, bezier = "customEase", style = "slidevert", })
