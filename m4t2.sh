#!/bin/bash

# SELinux Fixer
# Reports WHY processes were blocked using audit logs

AUDIT_LOG="/var/log/audit/audit.log"

if [[ $EUID -ne 0 ]]; then
    echo "Run this script as root"
    exit 1
fi

if ! command -v audit2why &>/dev/null; then
    echo "audit2why not found. Install policycoreutils-python-utils"
    exit 1
fi

if [[ ! -f $AUDIT_LOG ]]; then
    echo "Audit log not found!"
    exit 1
fi

echo "🔍 Scanning SELinux AVC denials..."
echo "-----------------------------------------"

AVC_COUNT=$(grep -c "avc:  denied" $AUDIT_LOG)

if [[ $AVC_COUNT -eq 0 ]]; then
    echo "✅ No SELinux denials found."
    exit 0
fi

echo "⚠ Found $AVC_COUNT SELinux denial(s)"
echo

grep "avc:  denied" $AUDIT_LOG | tail -20 | audit2why

echo
echo "-----------------------------------------"
echo "ℹ This report explains WHY access was denied."
echo "ℹ Fix by correcting context or enabling a boolean."
echo "ℹ Avoid using audit2allow blindly."
