#!/bin/bash
# Sway idle management script

swayidle -w \
    timeout 300 '~/.config/scripts/lock.sh' \
    timeout 600 'swaymsg "output * dpms off"' \
    resume 'swaymsg "output * dpms on"' \
    before-sleep '~/.config/scripts/lock.sh' &