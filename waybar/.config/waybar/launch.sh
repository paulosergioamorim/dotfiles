#!/bin/sh
# (Re)start waybar with the config that fits this machine:
# config.jsonc on laptops, desktop.jsonc when there is no battery.
dir="$HOME/.config/waybar"
config="$dir/desktop.jsonc"

for battery in /sys/class/power_supply/BAT*; do
    [ -e "$battery" ] && config="$dir/config.jsonc"
done

pkill -x waybar
exec waybar -c "$config"
