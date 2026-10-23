#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
wget -c https://github.com/unetbootin/unetbootin/releases/download/702/unetbootin-linux64-702.bin -O unetbootin.bin
chmod +x unetbootin.bin
sudo mv unetbootin.bin /usr/local/bin/unetbootin
cd $pwddir
