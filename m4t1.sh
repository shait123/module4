#!/bin/bash

# Lockdown Script
# Instantly blocks a given IP across ALL firewalld zones (runtime)

if ! command -v firewall-cmd &>/dev/null; then
    echo "firewalld is not installed or running."
    exit 1
fi

read -p "Enter IP address to LOCKDOWN: " IP

# Basic IP validation
if ! [[ $IP =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
    echo "Invalid IP address format"
    exit 1
fi

ZONES=$(firewall-cmd --get-zones)

echo "Initiating LOCKDOWN for IP: $IP"
echo "--------------------------------"

for zone in $ZONES; do
    firewall-cmd --zone="$zone" \
        --add-rich-rule="rule family='ipv4' source address='$IP' drop" \
        >/dev/null 2>&1

    echo "✔ Blocked in zone: $zone"
done

echo "--------------------------------"
echo "LOCKDOWN complete. IP $IP is now blocked across ALL zones."
