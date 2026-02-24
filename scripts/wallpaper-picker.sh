#!/usr/bin/env bash
wallpaper_path=$HOME/Pictures/Wallpapers
wallpapers_folder=$HOME/Pictures/Wallpapers/others
mkdir -p "$wallpapers_folder"
wallpaper_name="$(ls $wallpapers_folder | rofi -dmenu || pkill rofi)"
if [[ -n "$wallpaper_name" && -f $wallpapers_folder/$wallpaper_name ]]; then
    ln -sf "$wallpapers_folder/$wallpaper_name" "$wallpaper_path/Wallpaper"
    wall-change "$wallpaper_path/Wallpaper"
else
    exit 1
fi
