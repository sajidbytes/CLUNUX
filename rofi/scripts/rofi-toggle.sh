#!/bin/bash
# If rofi is already running, kill it and exit smoothly
if pgrep -x "rofi" > /dev/null; then
    pkill -x rofi
    exit 0
fi

# Get your monitor's resolution width and height
SCREEN_RES=$(xdotool getdisplaygeometry)
WIDTH=$(echo $SCREEN_RES | cut -d' ' -f1)
HEIGHT=$(echo $SCREEN_RES | cut -d' ' -f2)

# Open rofi with a transparent full-screen window boundary
rofi -width "$WIDTH" -height "$HEIGHT" -location 0 -show drun
