local function mod(s) return "SUPER + " .. s end
local function modShift(s) return "SUPER + SHIFT +" .. s end
local function modAlt(s) return "SUPER + ALT +" .. s end

local dsp = hl.dsp
local window = dsp.window
local workspace = dsp.workspace
local alacritty = "alacritty msg create-window || alacritty"

hl.bind(modShift("M"), function()
    local m = "eDP-1"
    if hl.get_monitor(m) ~= nil then
        hl.monitor({ output = "eDP-1", disabled = true })
    else
        hl.monitor({ output = "eDP-1", disabled = false })
    end
end)

hl.bind(mod("RETURN"), dsp.exec_cmd(alacritty))
hl.bind(modShift("RETURN"), dsp.exec_cmd("foot"))

hl.bind(modShift("E"), dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(modShift("Q"), window.close())
hl.bind(mod("F"), window.fullscreen())

-- Move focus with mainMod + arrow keys
hl.bind(mod("H"), dsp.focus({ direction = "left" }))
hl.bind(mod("J"), dsp.focus({ direction = "down" }))
hl.bind(mod("K"), dsp.focus({ direction = "up" }))
hl.bind(mod("L"), dsp.focus({ direction = "right" }))

-- Move window in current workspace
hl.bind(modShift("H"), window.move({ direction = "left" }))
hl.bind(modShift("J"), window.move({ direction = "down" }))
hl.bind(modShift("K"), window.move({ direction = "up" }))
hl.bind(modShift("L"), window.move({ direction = "right" }))

for i = 1, 10 do
    local key = i % 10
    hl.bind(mod(key), hl.dsp.focus({ workspace = i }))
    hl.bind(modShift(key), window.move({ workspace = i }))
end

-- scratchpads
hl.bind(mod("MINUS"), workspace.toggle_special("magic"))
hl.bind(modShift("MINUS"), window.move({ workspace = "special:magic" }))

hl.bind(mod("EQUAL"), workspace.toggle_special("term"))
hl.workspace_rule({
    workspace = "special:term",
    on_created_empty = "[float] " .. alacritty,
})
hl.window_rule({
    name = "term-scratchpad",
    match = {
        workspace = "special:term",
        float = true,
    },
    size = { "(monitor_w*0.5)", "(monitor_h*0.5)" },
    center = true,
})

hl.bind(modShift("EQUAL"), workspace.toggle_special("btop"))
hl.workspace_rule({
    workspace = "special:btop",
    on_created_empty = "[float] alacritty -e btop",
})
hl.window_rule({
    name = "btop-scratchpad",
    match = {
        workspace = "special:btop",
        float = true,
    },
    size = { "(monitor_w*0.2)", "(monitor_h*0.2)" },
    center = true,
})

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", dsp.exec_cmd("playerctl previous"), { locked = true })

-- Screenshots
hl.bind(mod("S"), dsp.exec_cmd("slurp | grim -g - ~/Pictures/Screenshots/$(date +%s).png"))
hl.bind(modShift("S"), dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))

-- Wallpaper shuffle
hl.bind(mod("W"), dsp.exec_cmd("~/.scripts/shuffle_wallpaper.sh"))

hl.bind(mod("R"), dsp.submap("resize"))
hl.define_submap("resize", function()
    hl.bind("h", window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
    hl.bind("j", window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
    hl.bind("k", window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
    hl.bind("l", window.resize({ x = 10, y = 0, relative = true }), { repeating = true })

    hl.bind("escape", dsp.submap("reset"))
end)

hl.bind(mod("M"), dsp.submap("mouse"))
hl.define_submap("mouse", function()
    hl.bind("j", dsp.exec_cmd("wlrctl pointer move 0 15"), { repeating = true })
    hl.bind("k", dsp.exec_cmd("wlrctl pointer move 0 -15"), { repeating = true })
    hl.bind("l", dsp.exec_cmd("wlrctl pointer move 15 0"), { repeating = true })
    hl.bind("h", dsp.exec_cmd("wlrctl pointer move -15 0"), { repeating = true })
    hl.bind("SHIFT + j", dsp.exec_cmd("wlrctl pointer move 0 100"), { repeating = true })
    hl.bind("SHIFT + k", dsp.exec_cmd("wlrctl pointer move 0 -100"), { repeating = true })
    hl.bind("SHIFT + l", dsp.exec_cmd("wlrctl pointer move 100 0"), { repeating = true })
    hl.bind("SHIFT + h", dsp.exec_cmd("wlrctl pointer move -100 0"), { repeating = true })
    hl.bind("s", dsp.exec_cmd("wlrctl pointer click left"), { repeating = true })
    hl.bind("d", dsp.exec_cmd("wlrctl pointer click middle"), { repeating = true })
    hl.bind("f", dsp.exec_cmd("wlrctl pointer click right"), { repeating = true })
    hl.bind("u", dsp.exec_cmd("wlrctl pointer scroll -5 0"), { repeating = true })
    hl.bind("n", dsp.exec_cmd("wlrctl pointer scroll 5 0"), { repeating = true })
    hl.bind("e", dsp.exec_cmd("wlrctl pointer scroll 0 -5"), { repeating = true })
    hl.bind("r", dsp.exec_cmd("wlrctl pointer scroll 0 5"), { repeating = true })

    hl.bind(
        "escape",
        dsp.exec_cmd(
            "hyprctl keyword cursor:inactive_timeout 3; hyprctl keyword cursor:hide_on_key_press true; hyprctl dispatch 'hl.dsp.submap('reset')'"
        )
    )
    -- # press starts continuous scroll
    -- bindl = ,u, exec, ~/.config/hypr/scripts/scrollhold up
    -- bindl = ,n, exec, ~/.config/hypr/scripts/scrollhold down
    -- bindl = ,e, exec, ~/.config/hypr/scripts/scrollhold left
    -- bindl = ,r, exec, ~/.config/hypr/scripts/scrollhold right

    -- # release stops
    -- bindr = ,u, exec, ~/.config/hypr/scripts/scrollhold-stop up
    -- bindr = ,n, exec, ~/.config/hypr/scripts/scrollhold-stop down
    -- bindr = ,e, exec, ~/.config/hypr/scripts/scrollhold-stop left
    -- bindr = ,r, exec, ~/.config/hypr/scripts/scrollhold-stop right
end)

hl.bind(
    mod("A"),
    dsp.exec_cmd(
        "wl-kbptr -c /home/xempt/.config/wl-kbptr/config && wlrctl pointer click left && hyprctl keyword cursor:inactive_timeout 3; hyprctl keyword cursor:hide_on_key_press true; hyprctl dispatch submap reset"
    )
)

-- # Entrypoint
-- # If you do not use cursor timeout or cursor:hide_on_key_press, you can delete its respective cals
-- bind=SUPER,m,exec,hyprctl keyword cursor:inactive_timeout 0; hyprctl keyword cursor:hide_on_key_press false; hyprctl dispatch submap cursor
