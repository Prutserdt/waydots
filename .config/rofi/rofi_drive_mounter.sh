#!/usr/bin/env bash

# Mount/unmount block devices using udisks2 and Polkit.
# No sudo or terminal is required.
#
# Required packages:
#   udisks2
#   polkit
#   polkit-gnome
#
# Start the Polkit agent from Hyprland:
#   exec-once = /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1

set -u

command -v rofi >/dev/null 2>&1 || {
    notify-send "Mount script" "rofi is not installed"
    exit 1
}

command -v udisksctl >/dev/null 2>&1 || {
    notify-send "Mount script" "udisks2 is not installed"
    exit 1
}

show_main_menu() {
    printf '%s\n' \
        "Mount" \
        "Unmount" \
        "Show Drives" |
        rofi -dmenu -i -p "Mount options"
}

show_drives() {
    local options=""

    while read -r device size type mountpoint; do
        [[ -z "$device" ]] && continue

        if [[ -n "$mountpoint" && "$mountpoint" != "-" ]]; then
            options+="$device"$'\t'"$size"$'\t'"$type"$'\t'"$mountpoint"$'\n'
        else
            options+="$device"$'\t'"$size"$'\t'"$type"$'\n'
        fi
    done < <(lsblk -nrpo NAME,SIZE,TYPE,MOUNTPOINT)

    printf '%s' "$options" |
        rofi -dmenu \
            -i \
            -no-custom \
            -p "Available drives"
}

get_device_options() {
    local requested_action="$1"
    local device size type mountpoint

    while read -r device size type mountpoint; do
        [[ -z "$device" ]] && continue

        case "$requested_action" in
            Mount)
                # Only offer mountable partitions/devices that are not mounted.
                if [[ "$type" == "part" || "$type" == "crypt" || "$type" == "loop" ]]; then
                    if [[ -z "$mountpoint" || "$mountpoint" == "-" ]]; then
                        printf '%s\t%s\t%s\n' "$device" "$size" "$type"
                    fi
                fi
                ;;

            Unmount)
                # Only offer currently mounted devices.
                if [[ -n "$mountpoint" && "$mountpoint" != "-" ]]; then
                    printf '%s\t%s\t%s\t%s\n' \
                        "$device" "$size" "$type" "$mountpoint"
                fi
                ;;
        esac
    done < <(lsblk -nrpo NAME,SIZE,TYPE,MOUNTPOINT)
}

select_device() {
    local requested_action="$1"
    local options selected

    options=$(get_device_options "$requested_action")

    if [[ -z "$options" ]]; then
        notify-send "$requested_action" "No suitable devices found"
        return 1
    fi

    selected=$(
        printf '%s\n' "$options" |
            rofi -dmenu \
                -i \
                -no-custom \
                -p "Select device to $requested_action"
    )

    # Return failure when Escape is pressed.
    [[ -n "$selected" ]] || return 1

    # The first column contains the complete device path.
    printf '%s\n' "$selected" | awk -F '\t' '{ print $1 }'
}

mount_device() {
    local device="$1"
    local output

    output=$(udisksctl mount -b "$device" 2>&1)
    if [[ $? -eq 0 ]]; then
        notify-send "Mounted successfully" "$device\n$output"
    else
        notify-send "Mount failed" "$device\n$output"
    fi
}

unmount_device() {
    local device="$1"
    local output

    output=$(udisksctl unmount -b "$device" 2>&1)
    if [[ $? -eq 0 ]]; then
        notify-send "Unmounted successfully" "$device\n$output"
    else
        notify-send "Unmount failed" "$device\n$output"
    fi
}

while true; do
    action=$(show_main_menu)
    menu_status=$?

    # Exit when Escape is pressed or the menu is closed.
    if [[ $menu_status -ne 0 || -z "$action" ]]; then
        exit 0
    fi

    case "$action" in
        "Show Drives")
            show_drives >/dev/null
            ;;

        "Mount"|"Unmount")
            device=$(select_device "$action")
            selection_status=$?

            # Return to the main menu after Escape.
            [[ $selection_status -ne 0 || -z "$device" ]] && continue

            if [[ "$action" == "Mount" ]]; then
                mount_device "$device"
            else
                unmount_device "$device"
            fi
            ;;

        *)
            notify-send "Mount script" "Unknown action: $action"
            ;;
    esac
done
