#!/bin/bash

bat=/sys/class/power_supply/BAT1

fg="#dfdfe0"
sub="#b6b8bb"
dim="#6f6f6f"
blu="#78a9ff"
grn="#25be6a"
red="#ee5396"

while true; do
    read -r cap <"$bat/capacity" 2>/dev/null
    read -r bat_stat <"$bat/status" 2>/dev/null
    if [[ $bat_stat == Charging ]]; then
        bat_val="<span color='$grn'>+${cap}%</span>"
    elif (( cap <= 20 )); then
        bat_val="<span color='$red'>${cap}%</span>"
    else
        bat_val="<span color='$fg'>${cap}%</span>"
    fi

    printf "<span color='%s'>BAT</span> %s  <span color='%s'>|</span>  <span color='%s'>%(%a %b %d)T</span> <span color='%s'>-</span> <span color='%s'><b>%(%H:%M)T</b></span> \n" \
        "$blu" "$bat_val" "$dim" "$sub" -1 "$dim" "$fg" -1

    sleep 5
done
