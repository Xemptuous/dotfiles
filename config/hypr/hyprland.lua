require("animations")
require("keybinds")
COLORS = require("selenized")

hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1.666667,
})

hl.monitor({
    output = "DP-3",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.on("monitor.added", function(monitor)
    if monitor.name ~= "eDP-1" then hl.monitor({ output = "eDP-1", disabled = true }) end
    -- hl.notification.create({
    --     text = "Monitor connected: " .. monitor.name,
    --     timeout = 3000,
    --     icon = "ok",
    -- })
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("dunst")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("~/.config/hypr/scripts/battery.sh")
    hl.exec_cmd("~/.config/hypr/scripts/toggle_monitor.sh")
end)

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
-- env = GDK_SCALE,2
-- env = QT_AUTO_SCREEN_SCALE_FACTOR,2
-- env = XCURSOR_SIZE,32

-- # scratchpads

hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 0,

        layout = "dwindle",
        resize_on_border = true,

        border_size = 1,
        col = {
            active_border = {
                colors = {
                    COLORS.red,
                    COLORS.yellow,
                    COLORS.green,
                    COLORS.blue,
                    COLORS.mauve,
                },
                angle = 20,
            },
            inactive_border = COLORS.surface1Alpha,
        },
    },

    decoration = {
        rounding = 1,
        active_opacity = 1.0,
        inactive_opacity = 0.7,

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = false,
            size = 3,
            passes = 2,
            ignore_opacity = true,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = false,
    },

    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 0,
        emulate_discrete_scroll = 0,

        repeat_delay = 200,
        repeat_rate = 90,

        sensitivity = 0.3, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            tap_button_map = "lmr",
            disable_while_typing = true,
        },
    },

    xwayland = {
        enabled = true,
        force_zero_scaling = true,
    },

    cursor = {
        no_hardware_cursors = true,
        inactive_timeout = 2,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        background_color = COLORS.crust,
    },

    debug = {
        -- disable_logs = true
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})
