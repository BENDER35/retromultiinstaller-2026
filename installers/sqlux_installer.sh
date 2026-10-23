#!/bin/bash
pwddir=$(pwd)
destinationpath="/opt/linuxemus/sqlux"
$pwddir/../commonscripts/instalator.sh git build-essential cmake libsdl2-dev
$pwddir/../commonscripts/gitinstaller.sh https://github.com/SinclairQL/sQLux sqlux --recursive
cd sqlux
cmake -B build/
make
mkdir -p $destinationpath
sudo cp -f ./build/sqlux $destinationpath
sudo cp -f ./sqlux.ini $destinationpath
sudo cp -rp ./roms $destinationpath/roms
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh sqlux