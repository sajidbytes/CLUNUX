#!/usr/bin/env bash

wall_dir="$HOME/Pictures/walls"
declare -A wallmap
options=""

for wall in "$wall_dir"/*; do
    name="$(basename "$wall")"
    wallmap["$name"]="$wall"
    options+="$name\x00icon\x1f$wall\n"
done

chosen="$(echo -en "$options" | rofi -dmenu -i -show-icons -p "Wallpaper" -theme ~/.config/rofi/wallpapers.rasi)"

[[ -z "$chosen" ]] && exit 0

selected="${wallmap[$chosen]}"

wal -n -i "$selected"

feh --bg-fill "$selected"
echo "feh --bg-fill '$selected'" > ~/.fehbg

~/.config/polybar/launch.sh
