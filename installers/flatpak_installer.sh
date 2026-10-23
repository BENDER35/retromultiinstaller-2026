#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh flatpak
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
sudo flatpak update -y
