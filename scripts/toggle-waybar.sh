#!/bin/bash

STATE_FILE="${XDG_RUNTIME_DIR:-/tmp}/waybar_hidden"

if [ -f "$STATE_FILE" ]; then
    rm "$STATE_FILE"
else
    touch "$STATE_FILE"
fi

pkill -SIGRTMIN+10 waybar
