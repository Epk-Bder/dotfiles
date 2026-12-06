#!/bin/sh

# vpn menu script using tofi

CHOSEN=$(printf "Disconnect\nIreland\nUSA\nNetherlands\n" | rofi -dmenu -i -p VPN)

if [ "$CHOSEN" = Disconnect ]; then
   nordvpn disconnect
else
   [ -n "$CHOSEN" ] && nordvpn connect $CHOSEN
fi
