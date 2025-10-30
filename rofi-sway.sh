#!/bin/bash

# Rofi launcher wrapper for Sway/Wayland
# This script ensures rofi works through Xwayland

# Make sure we have a DISPLAY set for Xwayland
if [ -z "$DISPLAY" ]; then
    export DISPLAY=:0
fi

# Force rofi to use X11 backend
export GDK_BACKEND=x11

# Launch rofi with the specified arguments or default to drun
if [ $# -eq 0 ]; then
    exec rofi -show drun
else
    exec rofi "$@"
fi