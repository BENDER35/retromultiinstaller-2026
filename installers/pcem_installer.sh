#!/bin/bash
#PCem analisis: https://malagaoriginal.blogspot.com/2018/11/pcem-emulador-de-pcs-antiguos-para.html
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh build-essential libsdl1.2-dev libopenal-dev libwxgtk3.2-dev automake glibc-source wget
mkdir -p pcem
cd pcem/
wget -c https://github.com/sarah-walker-pcem/pcem/archive/refs/tags/v17.tar.gz -O pcemv17.tar.gz
tar -zxvf pcemv17.tar.gz
rm pcemv17.tar.gz
cd pcem-17
./configure
make
sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh pcem
