#!/bin/bash
pwddir=$(pwd)
# Canonical-based distributions (Ubuntu and derivatives) usually ship snap by default.
if command -v snap >/dev/null 2>&1; then
    echo "snap is already installed. Nothing to do."
    exit 0
fi
$pwddir/../commonscripts/instalator.sh snapd
sudo systemctl enable --now snapd
sudo ln -sf /var/lib/snapd/snap /snap
