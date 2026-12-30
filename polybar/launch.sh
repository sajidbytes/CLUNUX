#!/bin/bash
killall -q polybar
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done
polybar main -c ~/.config/polybar/config.ini &
sleep 1
pkill nm-applet 2>/dev/null
nm-applet --indicator &
pkill blueman-applet 2>/dev/null
blueman-applet &
