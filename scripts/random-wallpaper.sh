#!/usr/bin/env bash
wallpaper_path="$HOME/Pictures/Wallpapers"
wallpapers_folder="$HOME/Pictures/Wallpapers/others"
##wallpapers_folder="$HOME/Pictures/Wallpapers/gruvbox"
mkdir -p "$wallpapers_folder"
current_wallpaper=$(readlink "$wallpaper_path/Wallpaper" 2> /dev/null)
current_wallpaper_name="$(basename "$current_wallpaper")"
wallpaper_list=($(ls "$wallpapers_folder"))
wallpaper_count=${#wallpaper_list[@]}
if [ $wallpaper_count -eq 0 ]; then
    echo "No wallpapers found in $wallpapers_folder"
    exit 1
fi
while true; do
    wallpaper_name="${wallpaper_list[RANDOM % wallpaper_count]}"
    if [[ "$wallpaper_name" != "$current_wallpaper_name" ]]; then
        break
    fi
done
ln -sf "$wallpapers_folder/$wallpaper_name" "$wallpaper_path/Wallpaper"
##wall-change "$wallpaper_path/wallpaper" &
$HOME/.config/scripts/wall-change.sh "$wallpaper_path/Wallpaper" &
