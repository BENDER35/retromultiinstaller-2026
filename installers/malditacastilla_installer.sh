#!/bin/bash
pwddir=$(pwd)
sudo dpkg --add-architecture i386
sudo apt-get update
$pwddir/../commonscripts/instalator.sh wget libc6-i386 libglib2.0-0:i386 libfuse2:i386 libgl1-mesa-glx:i386 libxxf86vm1:i386 libopenal1:i386 libssl1.1:i386
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames/malditacastilla
wget -c https://portablelinuxgames.org/pg4l/Maldita%20Castilla%201.0-r2-x86.run -O malditacastilla.run
chmod +x malditacastilla.run
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh malditacastilla