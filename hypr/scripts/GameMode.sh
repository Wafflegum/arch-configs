#!/bin/bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  ##
# Game Mode. Turning off all animations

notif="$HOME/.config/swaync/images/ja.png"
SCRIPTSDIR="$HOME/.config/hypr/scripts"


if [ "$(hyprctl -j getoption animations:enabled | jq .bool)" = true ]; then
    hyprctl eval 'hl.config({
        animations = { enabled = false },
        decoration = { shadow = { enabled = false }, blur = { enabled = false }, rounding = 0 },
        general = { gaps_in = 0, gaps_out = 0, border_size = 1 },
    })
    hl.window_rule({ name = "gamemode-opaque", match = { class = ".*" }, opacity = "1 override 1 override 1 override" })'
    awww kill
    notify-send -e -u low -i "$notif" " Gamemode:" " enabled"
else
    hyprctl reload
    awww-daemon > /dev/null 2>&1 &
    sleep 0.5
    awww img "$HOME/.config/rofi/.current_wallpaper"
    "$SCRIPTSDIR/Refresh.sh"
    notify-send -e -u normal -i "$notif" " Gamemode:" " disabled"
fi
