#!/bin/bash

# Get list of SSIDs
SSID_LIST=$(nmcli --fields "SECURITY,SSID" device wifi list | tail -n +2 | awk '{print $1 " " $2}' | sort -u)

# Prompt user to select an SSID
CHOSEN_SSID=$(echo "$SSID_LIST" | wofi --show dmenu --prompt "Select WiFi" --width 400 --height 300)

if [ -n "$CHOSEN_SSID" ]; then
    SSID=$(echo "$CHOSEN_SSID" | awk '{print $2}')
    # If network is secured, ask for password
    if [[ "$CHOSEN_SSID" == *"WPA"* ]] || [[ "$CHOSEN_SSID" == *"WEP"* ]]; then
        PASS=$((echo "") | wofi --show dmenu --prompt "Enter Password" --password)
        nmcli device wifi connect "$SSID" password "$PASS"
    else
        nmcli device wifi connect "$SSID"
    fi
fi
