#!/bin/env bash

chosen=$(cat $HOME/.config/rofi/app_list.txt | rofi -dmenu -c -bw 2 -i -p 'Run')

# Check if a choice was made
if [ -n "$chosen" ]; then
    # Launch the application
    notify-send "Starting application:" "$chosen"
    exec $chosen
fi
