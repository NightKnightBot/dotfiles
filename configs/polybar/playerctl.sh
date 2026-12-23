#!/usr/bin/env bash

color=${color:-#ffffff} # fallback

icon_color="%{F#FF0000}"
reset_color="%{F-}"

playerctlstatus=$(playerctl status 2>/dev/null)
song=$(playerctl metadata title 2>/dev/null)
artist=$(playerctl metadata artist 2>/dev/null)

if [[ -z "$playerctlstatus" ]]; then
    echo ""
elif [[ "$playerctlstatus" =~ "Playing" ]]; then
    if [[ -z "$artist" ]]; then
        echo "%{A1:playerctl pause:}$icon_color⏸️$reset_color $song%{A}"
    else
        echo "%{A1:playerctl pause:}$icon_color⏸️$reset_color $song%{A}"
    fi
else
    echo "%{A1:playerctl play:}$icon_color $song%{A}"
fi
