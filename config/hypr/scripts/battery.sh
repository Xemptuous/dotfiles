#!/bin/bash
threshold=15
while true; do
    battery_level=$(upower -i $(upower -e | grep 'BAT') | grep percentage | awk '{print $2}' | tr -d '%')
    status=$(upower -i $(upower -e | grep 'BAT') | grep state | awk '{print $2}')

    if [ "$battery_level" -le "$threshold" ] && [ "$status" == "discharging" ]; then
        notify-send "Battery Low" "${battery_level}% remaining" -u critical
    fi
    sleep 300 # Checks every 5 minutes
done

