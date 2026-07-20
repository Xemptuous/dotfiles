#!/bin/bash
# Example script to disable eDP-1 if DP-1/HDMI-A-1 is connected
if hyprctl monitors | grep -q "DP-3" || hyprctl monitors | grep -q "HDMI-A-1"; then
    hyprctl eval "hl.monitor({ output = 'eDP-1', disabled = true})"
else
    hyprctl eval "hl.monitor({ output = 'eDP-1', mode = 'preferred', position = 'auto', scale = 1.666667, })"
fi

pkill waybar
hyprctl eval "hl.dispatch(hl.dsp.exec_cmd('waybar'))"
