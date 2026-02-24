#!/usr/bin/env bash
config_file=~/.config/hyprland/hyprland.conf
if [ ! -f "$config_file" ]; then
    config_file=~/.config/hypr/hyprland.conf
fi
keybinds=$(grep -oP 'bind = [^,]+, [^,]+, [^,]+' $config_file | sed 's/bind = //; s/, exec//; s/, / = /')
rofi -dmenu -theme-str 'window {width: 50%;} listview {columns: 1;}' <<< "$keybinds"
