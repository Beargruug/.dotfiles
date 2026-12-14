#!/bin/bash

# Shows the Shure MV7 mute state, read from OpenMV7's menu bar item label.

NAME="${NAME:-mic}"

if ! pgrep -x OpenMV7 >/dev/null; then
    sketchybar --set "$NAME" drawing=off
    exit 0
fi

STATE=$(osascript -e 'tell application "System Events" to tell process "OpenMV7" to get description of menu bar item 1 of menu bar 2' 2>/dev/null)

case "$STATE" in
    *muted*)
        ICON="󰍭"
        ICON_COLOR="0xffed8796"
        ;;
    *live*)
        ICON="󰍬"
        ICON_COLOR="0xffc8c3bd"
        ;;
    *)
        sketchybar --set "$NAME" drawing=off
        exit 0
        ;;
esac

sketchybar --set "$NAME" drawing=on icon="$ICON" icon.color="$ICON_COLOR"
