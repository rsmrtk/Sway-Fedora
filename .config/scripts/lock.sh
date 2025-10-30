#!/bin/bash
# Sway lock screen script

# Use swaylock-effects if available, otherwise fallback to swaylock
if command -v swaylock-effects &> /dev/null; then
    swaylock-effects \
        --screenshots \
        --clock \
        --indicator \
        --indicator-radius 100 \
        --indicator-thickness 7 \
        --effect-blur 7x5 \
        --effect-vignette 0.5:0.5 \
        --ring-color 3385F5 \
        --key-hl-color 3457D5 \
        --line-color 00000000 \
        --inside-color 00000088 \
        --separator-color 00000000 \
        --grace 2 \
        --fade-in 0.2
elif command -v swaylock &> /dev/null; then
    swaylock -f -c 000000
else
    echo "No lock screen program found. Install swaylock or swaylock-effects."
    exit 1
fi