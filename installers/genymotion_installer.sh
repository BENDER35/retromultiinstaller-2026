#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget virtualbox
wget -c https://dl.genymotion.com/releases/genymotion-3.11.0/genymotion-3.11.0-linux_x64.run -O genymotion.run
chmod +x genymotion.run
sudo ./genymotion.run
rm -f genymotion.run
cd $pwddir
