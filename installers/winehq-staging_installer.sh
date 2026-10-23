#!/bin/bash
pwddir=$(pwd)
# Ensure WineHQ repository is configured
if ! ls /etc/apt/sources.list.d/winehq-*.sources >/dev/null 2>&1; then
    sudo mkdir -p /etc/apt/keyrings
    sudo wget -O /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key
    codename=$(. /etc/os-release && echo "$VERSION_CODENAME")
    sudo wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/ubuntu/dists/${codename}/winehq-${codename}.sources
    sudo apt update
fi
$pwddir/../commonscripts/instalator.sh winehq-staging
