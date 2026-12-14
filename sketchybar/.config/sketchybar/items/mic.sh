#!/bin/bash

sketchybar --add item mic right \
    --set mic \
    update_freq=1 \
    script="$PLUGIN_DIR/mic.sh" \
    --subscribe mic system_woke
