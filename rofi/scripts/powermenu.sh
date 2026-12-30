#!/usr/bin/env bash

# Options
shutdown='<> Shutdown'
reboot='() Reboot'
lock='/ Lock'
suspend='X Suspend'
logout='< Logout'
yes='✔ Yes'
no='✗ No'

# Rofi Command
rofi_command="rofi -dmenu -i -normal-window -p 'Session' -theme ~/.config/rofi/powermenu.rasi"

# Confirmation
confirm_exit() {
	echo -e "$yes\n$no" | rofi -dmenu\
		-i\
		-normal-window\
		-no-fixed-num-lines\
		-p "Are You Sure?"\
		-theme ~/.config/rofi/confirm.rasi
}

# Variable passed to rofi
options="$shutdown\n$reboot\n$lock\n$suspend\n$logout"

chosen="$(echo -e "$options" | $rofi_command)"
case $chosen in
    $shutdown)
		ans=$(confirm_exit)
		if [[ $ans == "$yes" ]]; then
			systemctl poweroff
		fi
        ;;
    $reboot)
		ans=$(confirm_exit)
		if [[ $ans == "$yes" ]]; then
			systemctl reboot
		fi
        ;;
    $lock)
		betterlockscreen -l || i3lock
        ;;
    $suspend)
		ans=$(confirm_exit)
		if [[ $ans == "$yes" ]]; then
			systemctl suspend
		fi
        ;;
    $logout)
		ans=$(confirm_exit)
		if [[ $ans == "$yes" ]]; then
			i3-msg exit
		fi
        ;;
esac
