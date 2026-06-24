#!/bin/bash
# Simple network manager with wofi

menu() {
    rofi -dmenu -p "Network" -l 15 -width 400 "$@"
}

get_status() {
    nmcli -t -f TYPE,STATE device status 2>/dev/null | grep "^wifi" | cut -d: -f2
}

toggle_wifi() {
    if [ "$(get_status)" = "connected" ] || [ "$(get_status)" = "connecting" ]; then
        nmcli radio wifi off
        notify-send "WiFi turned off"
    else
        nmcli radio wifi on
        notify-send "WiFi turned on"
    fi
}

list_networks() {
    nmcli -t -f SSID,SIGNAL,SECURITY device wifi list | awk -F: '!seen[$1]++ && $1 != "" {print $1, "(" int($2/20) " bars)", $3}' | column -t | sort
}

connect() {
    local ssid="$1"
    # Strip the bars and security info
    ssid=$(echo "$ssid" | awk '{for(i=1;i<=NF;i++) if($i ~ /^\(/) break; else printf "%s ", $i}')
    ssid="${ssid%"${ssid##*[! ]}"}"  # trim trailing

    local saved=$(nmcli -t -f NAME connection show | grep -F "$ssid" | head -1)
    if [ -n "$saved" ]; then
        nmcli connection up "$saved"
        notify-send "Connected to $ssid"
    else
        local pass=$(rofi -dmenu -p "Password for $ssid" -password -l 1 -width 400)
        [ -z "$pass" ] && return
        nmcli device wifi connect "$ssid" password "$pass"
        notify-send "Connected to $ssid"
    fi
}

show_info() {
    local info=$(nmcli -t -f GENERAL device show 2>/dev/null | grep -E "STATE|CONNECTION" | head -4)
    local ip=$(nmcli -t -f IP4.ADDRESS device show 2>/dev/null | head -1 | cut -d: -f2)
    rofi -dmenu -p "Info" -l 5 -width 400 <<EOF
Status: $(nmcli radio wifi | tr -d '\n' && echo "")
Connected: $(nmcli -t -f GENERAL.DEVICE device show 2>/dev/null | head -1 | cut -d: -f2)
IP: $ip
---
$info
EOF
}

action=$(printf "  Connect to WiFi\n  Toggle WiFi\n  Network Info" | menu -p "Network")

case "$action" in
    *Connect*)
        networks=$(list_networks)
        if [ -z "$networks" ]; then
            notify-send "No networks found"
            exit 0
        fi
        choice=$(echo "$networks" | menu -p "Select network")
        [ -n "$choice" ] && connect "$choice"
        ;;
    *Toggle*)
        toggle_wifi
        ;;
    *Info*)
        show_info
        ;;
esac
