#!/bin/bash

# Show power menu using rofi
choice=$(printf "Power Off\nReboot\nSuspend\nCancel" | rofi -dmenu -p "Power Menu")

# Act based on choice
case "$choice" in
  "Power Off") systemctl poweroff ;;
  "Reboot") systemctl reboot ;;
  "Suspend") systemctl suspend ;;
  *) exit 0 ;;
esac

