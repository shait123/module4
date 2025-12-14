#!/bin/bash

# Push SSH public key to multiple servers

PUB_KEY="$HOME/.ssh/id_ed25519.pub"
USER="your_username"

SERVERS=(
    192.168.1.10
    192.168.1.11
    192.168.1.12
    192.168.1.13
    192.168.1.14
    192.168.1.15
    192.168.1.16
    192.168.1.17
    192.168.1.18
    192.168.1.19
)

if [[ ! -f $PUB_KEY ]]; then
    echo "Public key not found: $PUB_KEY"
    exit 1
fi

for SERVER in "${SERVERS[@]}"; do
    echo "🔐 Pushing key to $SERVER"

    ssh "$USER@$SERVER" "mkdir -p ~/.ssh && chmod 700 ~/.ssh"
    cat "$PUB_KEY" | ssh "$USER@$SERVER" "cat >> ~/.ssh/authorized_keys"
    ssh "$USER@$SERVER" "chmod 600 ~/.ssh/authorized_keys"

    if [[ $? -eq 0 ]]; then
        echo "✅ Key installed on $SERVER"
    else
        echo "❌ Failed on $SERVER"
    fi

    echo "---------------------------------"
done

echo "🚀 SSH key push completed."

#This script automates SSH key distribution by creating secure .
#ssh directories and appending the public key to authorized_keys on multiple servers.