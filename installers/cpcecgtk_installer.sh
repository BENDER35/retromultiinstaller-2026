#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
wget -c https://bitbucket.org/norecess464/cpcec-gtk/raw/main/cpcec-gtk.deb
sudo dpkg -i cpcec-gtk.deb
sudo apt install -yf
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh cpcec-gtk