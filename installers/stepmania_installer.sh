#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh build-essential cmake gcc g++ libmad0-dev libgtk2.0-dev binutils-dev git-core make libasound2-dev yasm libc6-dev libogg-dev libvorbis-dev libbz2-dev zlib1g-dev libjpeg8-dev libpng-dev libxtst-dev libxrandr-dev libglew-dev libglu1-mesa-dev mesa-common-dev automake autoconf libva-dev libmad0-dev libbz2-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
$pwddir/../commonscripts/gitinstaller.sh https://github.com/stepmania/stepmania stepmania
cd stepmania
cd Build
cmake ..
cmake ..
make
sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh stepmania