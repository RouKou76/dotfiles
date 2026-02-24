#!/usr/bin/env bash
# Start swww daemon if not running
if ! pgrep -x swww-daemon > /dev/null; then
    swww-daemon --no-cache &
    # Wait until the daemon is ready
    while ! swww query > /dev/null 2>&1; do
        sleep 0.1
    done
fi
# Set wallpaper
mkdir -p ~/Pictures/Wallpapers
if [ ! -f ~/Pictures/Wallpapers/Wallpaper ]; then
    # Create default wallpaper if it doesn't exist
    convert -size 1920x1080 gradient:#1d2021-#282828 ~/Pictures/Wallpapers
fi
swww img -t none ~/Pictures/Wallpapers/Wallpaper &
