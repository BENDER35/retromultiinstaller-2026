#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
wget -c https://zoom.us/client/latest/zoom_amd64.deb -O zoom_amd64.deb
sudo dpkg -i zoom_amd64.deb
sudo apt install -fy
rm -f zoom_amd64.deb
cd $pwddir
